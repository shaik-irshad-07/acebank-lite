package com.acebank.lite.controllers;

import com.acebank.lite.service.BankService;
import com.acebank.lite.service.BankServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

@WebServlet("/reset-password")
public class ResetPasswordServlet extends HttpServlet {

    private final BankService bankService = new BankServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/reset-password.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String token = request.getParameter("token");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");
        if (newPassword != null) newPassword = newPassword.trim();
        if (confirmPassword != null) confirmPassword = confirmPassword.trim();

        String status = "failed";
        if (newPassword != null && newPassword.equals(confirmPassword)) {
            boolean updated = bankService.resetPasswordWithToken(token, newPassword);
            status = updated ? "success" : "invalid";
        } else {
            status = "mismatch";
        }

        String encodedStatus = URLEncoder.encode(status, StandardCharsets.UTF_8);
        String encodedToken = URLEncoder.encode(token == null ? "" : token, StandardCharsets.UTF_8);
        response.sendRedirect(request.getContextPath() + "/reset-password?token=" + encodedToken + "&status=" + encodedStatus);
    }
}
