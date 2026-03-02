package com.acebank.lite.service;


import com.acebank.lite.dao.BankUserDao;
import com.acebank.lite.dao.BankUserDaoImpl;

import com.acebank.lite.dao.LoanDao;
import com.acebank.lite.dao.LoanDaoImpl;
import com.acebank.lite.models.*;
import com.acebank.lite.models.*;
import com.acebank.lite.util.MailUtil;
import com.acebank.lite.util.PasswordUtil;
import lombok.extern.java.Log;

import java.math.BigDecimal;
import java.net.URLEncoder;

import java.sql.SQLException;
import java.nio.charset.StandardCharsets;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.concurrent.ThreadLocalRandom;

@Log
public class BankServiceImpl implements BankService {

    private final BankUserDao userDao = new BankUserDaoImpl(); // Or get via Singleton
    private final LoanDao loanDao = new LoanDaoImpl();
    private static final BigDecimal DAILY_LIMIT = new BigDecimal("500.00");


    @Override
    public Optional<LoginResult> authenticate(int accountNo, String plainPassword) {
        try {
            // 1. Get the hash using the new DAO method
            String storedHash = userDao.getPasswordHash(accountNo);

            // 2. Compare using BCrypt
            if (PasswordUtil.checkPassword(plainPassword, storedHash)) {
                // 3. If matched, fetch full details for the session
                return Optional.of(userDao.getUserDetails(accountNo));
            }
        } catch (SQLException e) {
            log.severe("Database error during login: " + e.getMessage());
        }
        return Optional.empty();
    }


    @Override
    public boolean changePassword(int accountNo, String oldPlain, String newPlain) throws SQLException {
        String storedHash = userDao.getPasswordHash(accountNo);

        if (PasswordUtil.checkPassword(oldPlain, storedHash)) {
            String newSecureHash = PasswordUtil.hashPassword(newPlain);
            return userDao.changePassword(accountNo, storedHash, newSecureHash);
        }
        return false;
    }


    @Override
    public boolean processDeposit(int accountNo, BigDecimal amount) {
        // Business Rule: No zero or negative deposits
        if (amount.compareTo(BigDecimal.ZERO) <= 0) {
            return false;
        }

        try {
            // Orchestrate the DAO call
            return userDao.deposit(accountNo, amount);
        } catch (SQLException e) {
            log.severe("Deposit Error for " + accountNo + ": " + e.getMessage());
            return false;
        }
    }


    @Override
    public String withdraw(int accountNo, BigDecimal amount) {
        try {
            // Rule 1: No negative or zero amounts
            if (amount.compareTo(BigDecimal.ZERO) <= 0) {
                return "Invalid amount.";
            }

            // Rule 2: Daily Limit Check
            BigDecimal alreadyWithdrawn = userDao.getDailyWithdrawalTotal(accountNo);
            BigDecimal projectedTotal = alreadyWithdrawn.add(amount);

            if (projectedTotal.compareTo(DAILY_LIMIT) > 0) {
                BigDecimal remaining = DAILY_LIMIT.subtract(alreadyWithdrawn);
                return "Limit exceeded. You can only withdraw $" + remaining + " more today.";
            }

            // Rule 3: Process the actual DB update via DAO
            boolean success = userDao.withdraw(accountNo, amount); // Reuses logic similar to transfer
            return success ? "SUCCESS" : "Insufficient balance or account error.";

        } catch (SQLException e) {
            return "System error. Please try later.";
        }
    }


    @Override
    public Optional<LoginResult> registerUser(User user) {
        // 1. Generate a unique account number
        int accountNumber = ThreadLocalRandom.current().nextInt(10000000, 99999999);
        // Hash before saving to DB
        String secureHash = PasswordUtil.hashPassword(user.passwordHash());

        // Create a new version of the record with the hash
        User secureUser = new User(
                user.userId(), user.firstName(), user.lastName(),
                user.aadhaarNo(), user.email(), secureHash, user.createdAt()
        );
        try {
            // 2. Save to Database via DAO
            boolean isSaved = userDao.signUp(secureUser, accountNumber);

            if (isSaved) {
                // 3. Send Welcome Email (Asynchronous is better, but this works for now)
                sendWelcomeEmail(user, accountNumber);

                // 4. Return the details to be used for the session
                return Optional.of(new LoginResult(
                        user.firstName(),
                        user.lastName(),
                        user.email(),
                        BigDecimal.ZERO,
                        accountNumber
                ));
            }
        } catch (Exception e) {
            log.severe("Signup Error: " + e.getMessage());
        }
        return Optional.empty();
    }


    private void sendWelcomeEmail(User user, int accNo) {
        String subject = "Welcome to AceBank";
        String msg = String.format("Dear %s,\n\nWelcome! Your account number is: %d.\nKeep it safe!",
                user.firstName(), accNo);
        try {
            MailUtil.sendMail(user.email(), subject, msg);
        } catch (Exception e) {
            log.warning("Email failed to send, but account was created.");
        }
    }

    @Override
    public BigDecimal getBalance(int accountNo) {
        try {
            return userDao.getBalance(accountNo);
        } catch (SQLException e) {
            log.severe("Could not fetch balance for: " + accountNo);
            return BigDecimal.ZERO; // Default fallback
        }
    }

    @Override
    public List<Transaction> getTransactionHistory(int accountNo) {
        try {
            return userDao.getStatement(accountNo);
        } catch (SQLException e) {
            log.severe("Could not fetch transactions for: " + accountNo);
            return List.of(); // Return empty list to avoid NullPointer in JSP
        }
    }

    @Override
    public ServiceResponse processTransfer(int fromAcc, int toAcc, BigDecimal amount) {
        // 1. Validation: Self-transfer
        if (fromAcc == toAcc) {
            sendTransferEmails(fromAcc, toAcc, amount, false,
                    "You cannot transfer money to your own account.", true);
            return new ServiceResponse(false, "You cannot transfer money to your own account.");
        }

        // 2. Validation: Positive amount
        if (amount == null || amount.compareTo(BigDecimal.ZERO) <= 0) {
            sendTransferEmails(fromAcc, toAcc, amount, false,
                    "Please enter a valid amount greater than zero.", false);
            return new ServiceResponse(false, "Please enter a valid amount greater than zero.");
        }

        try {
            // 3. Check if Recipient exists
            // This avoids triggering foreign key constraint errors in the DB
            if (!userDao.accountExists(toAcc)) {
                sendTransferEmails(fromAcc, toAcc, amount, false,
                        "Recipient account number " + toAcc + " not found.", false);
                return new ServiceResponse(false, "Recipient account number " + toAcc + " not found.");
            }

            // 4. Check Sender's Balance
            // We do this in the Service to provide a friendly message before hitting the DB
            BigDecimal currentBalance = userDao.getBalance(fromAcc);
            if (currentBalance.compareTo(amount) < 0) {
                sendTransferEmails(fromAcc, toAcc, amount, false,
                        "Insufficient balance. Your current balance is ₹" + currentBalance, true);
                return new ServiceResponse(false, "Insufficient balance. Your current balance is ₹" + currentBalance);
            }

            // 5. Atomic Transaction
            // We pass the amount to the DAO which handles Debit, Credit, and Logging
            boolean success = userDao.transfer(fromAcc, toAcc, amount);

            if (success) {
                log.info("Transfer Successful: ₹" + amount + " from " + fromAcc + " to " + toAcc);
                sendTransferEmails(fromAcc, toAcc, amount, true, "Transfer successful.", true);
                return new ServiceResponse(true, "Transfer Successful!");
            } else {
                sendTransferEmails(fromAcc, toAcc, amount, false,
                        "Transfer could not be processed. Please try again.", true);
                return new ServiceResponse(false, "Transfer could not be processed. Please try again.");
            }

        } catch (SQLException e) {
            log.severe("SQL Error during transfer: " + e.getMessage());
            sendTransferEmails(fromAcc, toAcc, amount, false,
                    "Database connection error. Please contact support.", true);
            return new ServiceResponse(false, "Database connection error. Please contact support.");
        } catch (Exception e) {
            log.severe("General Error during transfer: " + e.getMessage());
            sendTransferEmails(fromAcc, toAcc, amount, false,
                    "An unexpected error occurred.", true);
            return new ServiceResponse(false, "An unexpected error occurred.");
        }
    }

    private void sendTransferEmails(int fromAcc, int toAcc, BigDecimal amount, boolean success,
                                    String reason, boolean recipientKnown) {
        try {
            LoginResult sender = userDao.getUserDetails(fromAcc);
            String status = success ? "Successful" : "Failed";
            String amountText = amount == null ? "N/A" : amount.toPlainString();

            String senderSubject = "AceBank - Transfer " + status;
            String senderMsg = "Hi " + sender.firstName() + " " + sender.lastName() + ",\n\n"
                    + "Your transfer has " + (success ? "been completed" : "failed") + ".\n"
                    + "From Account: " + fromAcc + "\n"
                    + "To Account: " + toAcc + "\n"
                    + "Amount: ₹" + amountText + "\n"
                    + "Status: " + status + "\n"
                    + "Reason: " + reason + "\n\n"
                    + "If you did not authorize this transfer, please contact support immediately.\n\n"
                    + "Best regards,\nAceBank Team";

            MailUtil.sendMail(sender.email(), senderSubject, senderMsg);

            if (recipientKnown && fromAcc != toAcc) {
                try {
                    LoginResult recipient = userDao.getUserDetails(toAcc);
                    String recipientReason = success ? "Transfer successful." : "Transfer failed.";
                    String recipientSubject = "AceBank - Incoming Transfer " + status;
                    String recipientMsg = "Hi " + recipient.firstName() + " " + recipient.lastName() + ",\n\n"
                            + "A transfer to your account has " + (success ? "been completed" : "failed") + ".\n"
                            + "From Account: " + fromAcc + "\n"
                            + "To Account: " + toAcc + "\n"
                            + "Amount: ₹" + amountText + "\n"
                            + "Status: " + status + "\n"
                            + "Reason: " + recipientReason + "\n\n"
                            + "If you did not expect this transfer, please contact support.\n\n"
                            + "Best regards,\nAceBank Team";

                    MailUtil.sendMail(recipient.email(), recipientSubject, recipientMsg);
                } catch (Exception e) {
                    log.warning("Recipient transfer email failed for account " + toAcc + ": " + e.getMessage());
                }
            }
        } catch (Exception e) {
            log.warning("Sender transfer email failed for account " + fromAcc + ": " + e.getMessage());
        }
    }

    @Override
    public boolean recoverAccount(String email) {
        try {
            // 1. Get the joined details from DAO
            Optional<AccountRecoveryDTO> detailsOpt = userDao.getRecoveryDetails(email);

            if (detailsOpt.isPresent()) {
                AccountRecoveryDTO details = detailsOpt.get();

                // 2. Compose Email
                String subject = "AceBank - Account Recovery";
                String msg = "Hi " + details.firstName() + " " + details.lastName() + ",\n\n"
                        + "We found your account details associated with this email:\n"
                        + "- Account Number: " + details.accountNo() + "\n\n"
                        + "Note: For security reasons, we cannot email your password. "
                        + "Please use the 'Change Password' feature if you've forgotten it.\n\n"
                        + "Best regards,\nAceBank Team";

                MailUtil.sendMail(email, subject, msg);
                return true;
            }
        } catch (Exception e) {
            log.severe("Failed recovery for: " + email + " Error: " + e.getMessage());
        }
        return false;
    }

    @Override
    public boolean sendPasswordResetLink(String email, String baseResetUrl) {
        try {
            Optional<Integer> userIdOpt = userDao.getUserIdByEmail(email);
            if (userIdOpt.isEmpty()) {
                return false;
            }
            int userId = userIdOpt.get();
            String token = UUID.randomUUID().toString();
            LocalDateTime expiresAt = LocalDateTime.now().plusMinutes(30);
            userDao.savePasswordResetToken(userId, token, expiresAt);

            String link = baseResetUrl + "?token=" + URLEncoder.encode(token, StandardCharsets.UTF_8);
            String subject = "AceBank Password Reset Link";
            String msg = "We received a password reset request.\n\n"
                    + "Click this secure link to set a new password:\n"
                    + link + "\n\n"
                    + "This link expires in 30 minutes.\n"
                    + "If you did not request this, you can ignore this email.\n\n"
                    + "AceBank Team";
            MailUtil.sendMail(email, subject, msg);
            return true;
        } catch (Exception e) {
            log.severe("Failed to send reset link: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean resetPasswordWithToken(String token, String newPlainPassword) {
        if (token == null || token.trim().isEmpty() || newPlainPassword == null || newPlainPassword.length() < 8) {
            return false;
        }
        try {
            Optional<Integer> userIdOpt = userDao.getUserIdByValidResetToken(token);
            if (userIdOpt.isEmpty()) {
                return false;
            }
            String hash = PasswordUtil.hashPassword(newPlainPassword);
            boolean updated = userDao.updatePasswordByUserId(userIdOpt.get(), hash);
            if (updated) {
                userDao.deletePasswordResetToken(token);
            }
            return updated;
        } catch (Exception e) {
            log.severe("Failed to reset password: " + e.getMessage());
            return false;
        }
    }

    @Override
    public boolean applyForLoan(Integer userId, String loanType, double amount, double interestRate,
                                String applicantName, String email, String address, String aadhaarNo, String purpose) {
        if (userId == null || loanType == null || loanType.trim().isEmpty() || amount <= 0 || interestRate <= 0
                || applicantName == null || applicantName.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || address == null || address.trim().isEmpty()
                || aadhaarNo == null || aadhaarNo.trim().isEmpty()
                || purpose == null || purpose.trim().isEmpty()) {
            return false;
        }

        try {
            int rows = loanDao.insertLoan(
                    userId, loanType.trim(), amount, interestRate,
                    applicantName.trim(), email.trim(), address.trim(), aadhaarNo.trim(), purpose.trim()
            );
            if (rows > 0) {
                sendLoanApplicationEmail(userId, loanType, amount, interestRate, purpose);
                return true;
            }
        } catch (Exception e) {
            log.severe("Loan application failed for account " + userId + ": " + e.getMessage());
        }
        return false;
    }

    private void sendLoanApplicationEmail(int accountNumber, String loanType, double amount, double interestRate, String purpose) {
        try {
            LoginResult details = userDao.getUserDetails(accountNumber);
            String subject = "AceBank Loan Application Received";
            String msg = "Dear " + details.firstName() + ",\n\n"
                    + "Your loan application has been submitted successfully.\n"
                    + "Loan Type: " + loanType + "\n"
                    + "Requested Amount: " + amount + "\n"
                    + "Interest Rate: " + interestRate + "%\n"
                    + "Purpose: " + purpose + "\n"
                    + "Status: Pending review\n\n"
                    + "Regards,\nAceBank Team";
            MailUtil.sendMail(details.email(), subject, msg);
        } catch (Exception e) {
            log.warning("Loan saved, but confirmation email failed for account " + accountNumber);
        }
    }


}
