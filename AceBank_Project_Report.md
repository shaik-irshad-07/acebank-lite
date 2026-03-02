# AceBank Lite - Project Explanation and Viva Notes

**Date:** 2026-02-27

**Scope:** Entire project structure + backend explanation, including logic and why it is used. Secrets in configs are redacted.

---

**Project Structure (Top Level)**
- `pom.xml`: Maven build file that defines dependencies (Servlet API, JDBC, BCrypt, Mail, etc.), plugins, and packaging.
- `src/main/java`: All backend Java code (controllers, service layer, DAO layer, models, utils, filters).
- `src/main/resources`: Configuration and SQL resources used by the backend at runtime.
- `src/main/webapp`: JSP views, CSS, and web.xml for the web layer.
- `target`: Maven build output. Generated automatically and not edited by hand.

---

**Backend Architecture (Why This Structure Is Used)**
- Controllers handle HTTP requests and decide what to do next. This keeps request/response logic in one place.
- Service layer enforces business rules (validation, daily limits, account rules) and calls DAOs. This prevents rules from being duplicated in many controllers.
- DAO layer executes SQL and handles database interactions. This keeps DB logic separated and testable.
- Models carry data between layers without exposing DB ResultSets or raw maps.
- Utilities (config, mail, password, DB connection) centralize common logic and avoid duplication.
- Filter protects sensitive pages without requiring every controller to re-check login.

---

**Backend Code Explanation by Package**

**Controllers**
- `src/main/java/com/acebank/lite/controllers/Home.java`
  - Logic: Single dashboard endpoint for GET (render) and POST (actions: deposit, withdraw, transfer).
  - Why: Centralizes dashboard actions into one servlet and uses redirect-after-post to prevent form re-submission.
- `src/main/java/com/acebank/lite/controllers/Login.java`
  - Logic: Validates credentials via service, sets session attributes, loads transactions.
  - Why: Uses service for authentication and session priming so UI renders immediately with balance and history.
- `src/main/java/com/acebank/lite/controllers/SignUp.java`
  - Logic: Collects sign-up info, calls service to register, starts session.
  - Why: Keeps password hashing and account creation in the service layer for consistency and security.
- `src/main/java/com/acebank/lite/controllers/Loan.java`
  - Logic: GET pre-fills loan form; POST validates inputs, calculates interest rate, stores request via service.
  - Why: Separates request validation and business logic (interest calculation) before DB insert.
- `src/main/java/com/acebank/lite/controllers/LoansServlet.java`
  - Logic: Auth guard and forwards to loan options page.
  - Why: Keeps loan view routing explicit and secure.
- `src/main/java/com/acebank/lite/controllers/Deposit.java`
  - Logic: Handles deposit action by calling service and updating session balance.
  - Why: Direct deposit endpoint can be used by forms or API-like calls separate from dashboard flow.
- `src/main/java/com/acebank/lite/controllers/ForgotPasswordServlet.java`
  - Logic: Generates password reset link via service and redirects with status.
  - Why: Uses token-based reset for security (no direct password reset without token).
- `src/main/java/com/acebank/lite/controllers/ResetPasswordServlet.java`
  - Logic: Validates token + new password and updates password via service.
  - Why: Enforces secure reset logic and token expiration in service/DAO.
- `src/main/java/com/acebank/lite/controllers/Logout.java`
  - Logic: Invalidates session and redirects to index.
  - Why: Prevents reuse of session after logout.
- `src/main/java/com/acebank/lite/controllers/ErrorHandler.java`
  - Logic: Central error handler mapping HTTP error codes to a friendly message.
  - Why: Gives consistent error UI and avoids exposing internal details.

**Legacy/Prototype Controllers (Likely Unused or Older Flow)**
- `src/main/java/com/acebank/lite/controllers/LoginServlet.java`
- `src/main/java/com/acebank/lite/controllers/LogoutServlet.java`
- `src/main/java/com/acebank/lite/controllers/DashboardServlet.java`
- `src/main/java/com/acebank/lite/controllers/ApplyLoanServlet.java`
  - These use `javax.servlet` and simpler flows. They appear to be older prototypes or unused. Keep only if you still use those URLs.

---

**Service Layer**
- `src/main/java/com/acebank/lite/service/BankService.java`
  - Interface for core business operations (auth, transfer, deposit, withdraw, reset, loan).
  - Why: Enables clean separation and easy future swapping/testing.
- `src/main/java/com/acebank/lite/service/BankServiceImpl.java`
  - Logic: Central business rules.
  - Key rules and why:
    - Passwords hashed with BCrypt for security.
    - Deposit/withdraw validation prevents invalid amounts.
    - Daily withdrawal limit enforced to reduce risk of rapid loss.
    - Transfers check recipient existence and sender balance to avoid DB errors and give user-friendly messages.
    - Token-based password reset to protect accounts.
    - Loan validation ensures required fields are present and valid.
    - Email notifications on signup, transfer, and loan submission for user confirmation and audit trail.

---

**DAO Layer (Database Access)**
- `src/main/java/com/acebank/lite/dao/BankUserDao.java`
  - Interface of all account, transaction, and password operations.
  - Why: Keeps database logic replaceable and consistent.
- `src/main/java/com/acebank/lite/dao/BankUserDaoImpl.java`
  - Logic: Executes SQL using `QueryLoader`.
  - Why: SQL is externalized in YAML for maintainability.
  - Important logic:
    - Uses transactions for deposit, withdraw, and transfer so all steps succeed or roll back.
    - Uses `BALANCE >= ?` checks in SQL to prevent overdraft.
    - Uses reset tokens table for password reset.
- `src/main/java/com/acebank/lite/dao/LoanDao.java`
- `src/main/java/com/acebank/lite/dao/LoanDaoImpl.java`
  - Logic: Creates loans table (if missing), inserts with details, falls back to minimal insert.
  - Why: Ensures loan request data is stored even when some details are missing.

---

**Models (Data Transfer Objects)**
- `src/main/java/com/acebank/lite/models/User.java`: User record; carries signup info and hashed password.
- `src/main/java/com/acebank/lite/models/LoginResult.java`: Minimal user data after login to populate session.
- `src/main/java/com/acebank/lite/models/Transaction.java`: Represents a transaction row.
- `src/main/java/com/acebank/lite/models/Account.java`: Account record with balance and status.
- `src/main/java/com/acebank/lite/models/ServiceResponse.java`: Simple success + message response for services.
- `src/main/java/com/acebank/lite/models/AccountRecoveryDTO.java`: DTO for account recovery email.

---

**Utilities**
- `src/main/java/com/acebank/lite/util/ConfigKeys.java`
  - Logic: Central constants for config keys.
  - Why: Avoids magic strings and typos.
- `src/main/java/com/acebank/lite/util/ConfigLoader.java`
  - Logic: Loads config from properties and environment variables.
  - Why: Allows safe deployment on cloud with env vars while keeping local config.
- `src/main/java/com/acebank/lite/util/ConnectionManager.java`
  - Logic: Singleton DB connection and schema initialization once.
  - Why: Ensures schema exists and avoids repeated initialization costs.
- `src/main/java/com/acebank/lite/util/DBConnection.java`
  - Logic: Direct connection for loan DAO (legacy path).
  - Why: Older helper; ideally merge with `ConnectionManager` for consistency.
- `src/main/java/com/acebank/lite/util/QueryLoader.java`
  - Logic: Loads SQL from `sql/queries.yaml`.
  - Why: Keeps SQL centralized and readable.
- `src/main/java/com/acebank/lite/util/MailUtil.java`
  - Logic: Sends SMTP email using config.
  - Why: Central mail feature used across signup, transfers, and resets.
- `src/main/java/com/acebank/lite/util/PasswordUtil.java`
  - Logic: Hashes and verifies passwords using BCrypt, with a legacy fallback.
  - Why: Strong security with compatibility for older plaintext data.

---

**Filter**
- `src/main/java/com/acebank/lite/filters/AuthFilter.java`
  - Logic: Blocks access to protected URLs unless session has `accountNumber`.
  - Why: Central security gate instead of repeating login checks in every controller.

---

**Resources (SQL + Config)**
- `src/main/resources/sql/queries.yaml`
  - Logic: SQL queries grouped by domain (`user`, `account`, `transaction`).
  - Why: Keeps SQL easy to manage and update.
- `src/main/resources/sql/schema_initializer.sql`
  - Logic: Creates tables if missing.
  - Why: Makes the app self-initializing in dev or new deployments.
- `src/main/resources/application-dev.properties`
  - Logic: Local DB and SMTP settings.
  - Why: Enables development without hardcoding in Java.
  - Note: Store real secrets in environment variables for production.

---

**Core Logic Flows (Why They Are Used)**
- **Login**: Controller calls service, which verifies BCrypt hash, then returns session data.
  - Why: Security and separation of concerns.
- **Transfer**: Service validates, DAO performs debit + credit + transaction log in one DB transaction.
  - Why: Atomicity (all or nothing) and data consistency.
- **Withdraw**: Service enforces daily limit, DAO reduces balance and logs withdrawal.
  - Why: Protects against excessive withdrawals.
- **Deposit**: DAO updates balance and logs deposit.
  - Why: Ensures audit trail.
- **Password Reset**: Token stored in DB with expiry, used to verify reset request.
  - Why: Prevents unauthorized password changes.
- **Loan Apply**: Service validates fields and stores loan request, then notifies user.
  - Why: Ensures correct data before DB write.

---

**Viva Questions and Answers (20)**
1. **Q:** Why do we use a service layer?  
   **A:** To centralize business logic and avoid duplicating rules in multiple controllers.
2. **Q:** Why use BCrypt for passwords?  
   **A:** It is a strong hashing algorithm with salting and cost factor, resistant to brute force.
3. **Q:** Why use database transactions in transfer?  
   **A:** To ensure debit, credit, and log all succeed together or none do.
4. **Q:** What is the purpose of `AuthFilter`?  
   **A:** It blocks unauthorized access to protected pages using session checks.
5. **Q:** Why externalize SQL in `queries.yaml`?  
   **A:** Easier maintenance and reduces SQL scattered across code.
6. **Q:** Why validate recipient existence before transfer?  
   **A:** To avoid FK errors and provide a clear user message.
7. **Q:** Why check daily withdrawal limits?  
   **A:** To reduce risk of large unexpected withdrawals and enforce bank policy.
8. **Q:** Why use a reset token instead of emailing passwords?  
   **A:** Passwords should never be emailed; reset tokens are safer and time-limited.
9. **Q:** What is the role of `ServiceResponse`?  
   **A:** To return success/failure and a message in a structured way.
10. **Q:** Why is `ConnectionManager` used?  
    **A:** It centralizes DB connections and initializes schema on first use.
11. **Q:** Why separate DAO from service?  
    **A:** DAO focuses on SQL; service focuses on business logic.
12. **Q:** What does `Transaction` model represent?  
    **A:** A row in the TRANSACTIONS table with type, amount, and timestamp.
13. **Q:** Why use `Optional` in `authenticate`?  
    **A:** It makes absence of data explicit and prevents null checks.
14. **Q:** How does `LoanDaoImpl` ensure table exists?  
    **A:** It runs a CREATE TABLE IF NOT EXISTS before inserting.
15. **Q:** Why are some servlets marked as legacy?  
    **A:** They use older login flows and may not be mapped in current routing.
16. **Q:** How is balance consistency maintained?  
    **A:** Updates and logs happen within transactions and validated by SQL constraints.
17. **Q:** Why use session attributes after login?  
    **A:** To avoid re-fetching user data on every request.
18. **Q:** What happens if email sending fails?  
    **A:** The app logs it but continues, ensuring core operation is not blocked.
19. **Q:** Why do we store password reset tokens in DB?  
    **A:** To validate reset requests and enforce expiry securely.
20. **Q:** Why is `schema_initializer.sql` run?  
    **A:** To ensure required tables exist without manual setup.

---

**Notes**
- If you want this document updated with frontend explanations or diagrams, tell me which sections.
