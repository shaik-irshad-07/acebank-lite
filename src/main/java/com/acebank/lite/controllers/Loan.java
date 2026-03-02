package com.acebank.lite.controllers;

import com.acebank.lite.service.BankService;
import com.acebank.lite.service.BankServiceImpl;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Locale;

@WebServlet("/applyLoan")
public class Loan extends HttpServlet {

    private final BankService bankService = new BankServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("accountNumber") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String loanType = request.getParameter("loanType");
        if (loanType == null || loanType.trim().isEmpty()) {
            loanType = "Personal Loan";
        }

        Object firstName = session.getAttribute("firstName");
        Object lastName = session.getAttribute("lastName");
        Object email = session.getAttribute("email");
        String fullName = ((firstName != null ? firstName.toString() : "") + " " + (lastName != null ? lastName.toString() : "")).trim();

        request.setAttribute("loanType", loanType);
        request.setAttribute("applicantName", fullName);
        request.setAttribute("email", email != null ? email.toString() : "");
        request.getRequestDispatcher("/applyloan.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("accountNumber") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            Integer accountNumber = (Integer) session.getAttribute("accountNumber");
            String loanType = request.getParameter("loanType");
            double amount = Double.parseDouble(request.getParameter("amount"));
            String applicantName = request.getParameter("applicantName");
            String email = request.getParameter("email");
            String address = request.getParameter("address");
            String aadhaarNo = request.getParameter("aadhaarNo");
            String purpose = request.getParameter("purpose");
            if (loanType == null || loanType.trim().isEmpty() || amount <= 0) {
                response.sendRedirect(request.getContextPath() + "/loans");
                return;
            }
            if (aadhaarNo == null || !aadhaarNo.matches("\\d{12}")) {
                String encodedLoan = URLEncoder.encode(loanType, StandardCharsets.UTF_8);
                response.sendRedirect(request.getContextPath() + "/applyLoan?loanType=" + encodedLoan + "&error=true");
                return;
            }

            double interestRate = switch (loanType.toLowerCase(Locale.ROOT)) {
                case "personal loan" -> 10.0;
                case "home loan" -> 8.0;
                case "car loan" -> 9.0;
                case "education loan" -> 6.0;
                default -> 0;
            };

            boolean isApplied = bankService.applyForLoan(
                    accountNumber, loanType, amount, interestRate,
                    applicantName, email, address, aadhaarNo, purpose
            );

            if (isApplied) {
                response.sendRedirect(request.getContextPath() + "/LoanThankYou.jsp");
            } else {
                String encodedLoan = URLEncoder.encode(loanType, StandardCharsets.UTF_8);
                response.sendRedirect(request.getContextPath() + "/applyLoan?loanType=" + encodedLoan + "&error=true");
            }

        } catch (Exception e) {
            response.sendRedirect(request.getContextPath() + "/loans");
        }
    }
}
