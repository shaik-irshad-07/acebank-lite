package com.acebank.lite.dao;

public interface LoanDao {
    int insertLoan(Integer accountNumber, String loanType, double amount, double interestRate,
                   String applicantName, String email, String address, String aadhaarNo, String purpose);
}
