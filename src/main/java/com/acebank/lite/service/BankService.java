package com.acebank.lite.service;



import com.acebank.lite.models.LoginResult;
import com.acebank.lite.models.ServiceResponse;
import com.acebank.lite.models.Transaction;
import com.acebank.lite.models.User;


import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;
import java.util.Optional;

public interface BankService {

    Optional<LoginResult> authenticate(int accountNo, String password) throws SQLException;

    boolean changePassword(int accountNo, String oldPlain, String newPlain) throws SQLException;

    boolean processDeposit(int accountNo, BigDecimal amount);

    BigDecimal getBalance(int accountNo);

    List<Transaction> getTransactionHistory(int accountNo);

    ServiceResponse processTransfer(int fromAcc, int toAcc, BigDecimal amount);

    String withdraw(int accountNo, BigDecimal amount);

    Optional<LoginResult> registerUser(User user);

    public boolean recoverAccount(String email);

    boolean sendPasswordResetLink(String email, String baseResetUrl);

    boolean resetPasswordWithToken(String token, String newPlainPassword);

    boolean applyForLoan(Integer userId, String loanType, double amount, double interestRate,
                         String applicantName, String email, String address, String aadhaarNo, String purpose);
}
