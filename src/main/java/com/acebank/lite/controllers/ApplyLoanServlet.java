package com.acebank.lite.controllers; // Change this to your actual package name

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/applyLoanLegacy")
public class ApplyLoanServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // 1. Retrieve data from the form
        String loanType = request.getParameter("loanType");
        String amount = request.getParameter("amount");

        // 2. Process the data (e.g., save to database)
        System.out.println("Loan Applied: " + loanType + " for ₹" + amount);

        // 3. Send response back to user
        response.setContentType("text/html");
        response.getWriter().write("<h3>Success! Your application for " + loanType + " is received.</h3>");
    }
}
