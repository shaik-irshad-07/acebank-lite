<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Set New Password | AceBank</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background: #0a0a0a; color: #fff; min-height: 100vh; display: flex; justify-content: center; align-items: center; padding: 20px; }
        .card { width: 100%; max-width: 430px; background: rgba(20,20,25,0.92); border: 1px solid rgba(255,255,255,0.1); border-radius: 16px; padding: 28px; }
        h2 { margin-bottom: 8px; }
        p { color: #95a2b8; margin-bottom: 16px; }
        label { display: block; margin-bottom: 8px; color: #cfdaf0; }
        input { width: 100%; padding: 12px; border-radius: 10px; border: 1px solid rgba(255,255,255,0.14); background: rgba(255,255,255,0.03); color: #fff; margin-bottom: 14px; }
        button { width: 100%; padding: 12px; border: none; border-radius: 10px; background: linear-gradient(135deg, #00f2ff, #7000ff); color: #fff; font-weight: 700; cursor: pointer; }
        .msg { margin-bottom: 12px; padding: 10px 12px; border-radius: 8px; font-size: 0.9rem; }
        .ok { background: rgba(0, 255, 157, 0.12); border: 1px solid rgba(0, 255, 157, 0.35); color: #8effcf; }
        .err { background: rgba(255, 80, 110, 0.12); border: 1px solid rgba(255, 80, 110, 0.35); color: #ff8ba1; }
        .link { display: inline-block; margin-top: 12px; color: #00f2ff; text-decoration: none; }
    </style>
</head>
<body>
<div class="card">
    <h2>Set New Password</h2>
    <p>Enter your new password to complete reset.</p>

    <% if ("success".equals(request.getParameter("status"))) { %>
    <div class="msg ok">Password set successfully.</div>
    <a class="link" href="${pageContext.request.contextPath}/login.jsp">Go to Login</a>
    <% } else { %>

    <% if ("mismatch".equals(request.getParameter("status"))) { %>
    <div class="msg err">Passwords do not match.</div>
    <% } else if ("invalid".equals(request.getParameter("status"))) { %>
    <div class="msg err">Reset link is invalid or expired.</div>
    <% } else if ("failed".equals(request.getParameter("status"))) { %>
    <div class="msg err">Could not set password. Try again.</div>
    <% } %>

    <form action="${pageContext.request.contextPath}/reset-password" method="post">
        <input type="hidden" name="token" value="${param.token}">

        <label for="newPassword">New Password</label>
        <input id="newPassword" type="password" name="newPassword" minlength="8" required placeholder="Minimum 8 characters">

        <label for="confirmPassword">Confirm Password</label>
        <input id="confirmPassword" type="password" name="confirmPassword" minlength="8" required placeholder="Re-enter password">

        <button type="submit">Set Password</button>
    </form>
    <% } %>
</div>
</body>
</html>
