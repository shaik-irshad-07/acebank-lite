package com.acebank.lite.filters;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

// This defines the "Restricted Area." Any request to /home, /Withdraw, or /Transfer must pass through this guard first.
@WebFilter(urlPatterns = {"/home", "/Withdraw", "/Transfer", "/getStatement", "/loans", "/applyLoan", "/WEB-INF/views/*"})
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

//        The false parameter is crucial. It tells Tomcat: "If a session already exists, give it to me. If not, do not create a new one."
        HttpSession session = httpRequest.getSession(false);

        // Check if the user is logged in
        boolean isLoggedIn = (session != null && session.getAttribute("accountNumber") != null);

        if (isLoggedIn) {
            // User is authenticated, pass the request along the chain
            chain.doFilter(request, response);
        } else {
            // User is not logged in, kick them back to the login page
            String requestPath = httpRequest.getRequestURI().substring(httpRequest.getContextPath().length());
            String redirectTarget = "/home";
            if ("/loans".equals(requestPath) || "/applyLoan".equals(requestPath)) {
                redirectTarget = "/loans";
            }
            String encodedTarget = URLEncoder.encode(redirectTarget, StandardCharsets.UTF_8);
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login.jsp?error=unauthorized&redirect=" + encodedTarget);
        }
    }

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void destroy() {
    }
}
