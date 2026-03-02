package com.acebank.lite.dao;

import com.acebank.lite.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Statement;

public class LoanDaoImpl implements LoanDao {

    private static final String CREATE_LOAN_TABLE_SQL =
            "CREATE TABLE IF NOT EXISTS LOANS (" +
                    "ID INT AUTO_INCREMENT PRIMARY KEY," +
                    "USER_ID INT NOT NULL," +
                    "LOAN_TYPE VARCHAR(100) NOT NULL," +
                    "AMOUNT DECIMAL(15,2) NOT NULL," +
                    "INTEREST_RATE DECIMAL(5,2) NOT NULL," +
                    "STATUS VARCHAR(30) NOT NULL DEFAULT 'Pending'," +
                    "APPLICANT_NAME VARCHAR(150)," +
                    "EMAIL VARCHAR(255)," +
                    "ADDRESS VARCHAR(500)," +
                    "AADHAAR_NO VARCHAR(12)," +
                    "PURPOSE VARCHAR(255)," +
                    "CREATED_AT TIMESTAMP DEFAULT CURRENT_TIMESTAMP," +
                    "FOREIGN KEY (USER_ID) REFERENCES USERS(USER_ID) ON DELETE CASCADE" +
                    ")";

    private static final String INSERT_LOAN_SQL_WITH_DETAILS =
            "INSERT INTO LOANS (USER_ID, LOAN_TYPE, AMOUNT, INTEREST_RATE, STATUS, APPLICANT_NAME, EMAIL, ADDRESS, AADHAAR_NO, PURPOSE) " +
                    "SELECT USER_ID, ?, ?, ?, ?, ?, ?, ?, ?, ? FROM ACCOUNTS WHERE ACCOUNT_NO = ?";
    private static final String INSERT_LOAN_SQL_BASIC =
            "INSERT INTO LOANS (USER_ID, LOAN_TYPE, AMOUNT, INTEREST_RATE, STATUS) " +
                    "SELECT USER_ID, ?, ?, ?, ? FROM ACCOUNTS WHERE ACCOUNT_NO = ?";

    @Override
    public int insertLoan(Integer accountNumber, String loanType,
                          double amount, double interestRate,
                          String applicantName, String email, String address, String aadhaarNo, String purpose) {

        if (accountNumber == null || loanType == null || applicantName == null || email == null) {
            return 0;
        }

        int rows = 0;

        try (Connection conn = DBConnection.getConnection()) {
            if (conn == null) {
                return 0;
            }
            ensureLoanTable(conn);
            rows = insertWithDetails(conn, accountNumber, loanType, amount, interestRate, applicantName, email, address, aadhaarNo, purpose);

            if (rows == 0) {
                rows = insertBasic(conn, accountNumber, loanType, amount, interestRate);
            }

        } catch (SQLException e) {
            System.out.println("Error inserting loan:");
            e.printStackTrace();
        }

        return rows;
    }

    private void ensureLoanTable(Connection conn) throws SQLException {
        try (Statement st = conn.createStatement()) {
            st.execute(CREATE_LOAN_TABLE_SQL);
        }
    }

    private int insertWithDetails(Connection conn, Integer accountNumber, String loanType,
                                  double amount, double interestRate,
                                  String applicantName, String email, String address, String aadhaarNo, String purpose) {
        try (PreparedStatement ps = conn.prepareStatement(INSERT_LOAN_SQL_WITH_DETAILS)) {
            ps.setString(1, loanType);
            ps.setDouble(2, amount);
            ps.setDouble(3, interestRate);
            ps.setString(4, "Pending");
            ps.setString(5, applicantName);
            ps.setString(6, email);
            ps.setString(7, address);
            ps.setString(8, aadhaarNo);
            ps.setString(9, purpose);
            ps.setInt(10, accountNumber);
            return ps.executeUpdate();
        } catch (SQLException ignored) {
            return 0;
        }
    }

    private int insertBasic(Connection conn, Integer accountNumber, String loanType, double amount, double interestRate)
            throws SQLException {
        try (PreparedStatement ps = conn.prepareStatement(INSERT_LOAN_SQL_BASIC)) {
            ps.setString(1, loanType);
            ps.setDouble(2, amount);
            ps.setDouble(3, interestRate);
            ps.setString(4, "Pending");
            ps.setInt(5, accountNumber);
            return ps.executeUpdate();
        }
    }
}
