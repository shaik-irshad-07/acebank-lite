<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reset Password | AceBank</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background: #0a0a0a; color: #fff; min-height: 100vh; display: flex; flex-direction: column; }
        header { display: flex; justify-content: space-between; align-items: center; padding: 20px 50px; background: rgba(20,20,25,0.9); border-bottom: 1px solid rgba(255,255,255,0.1); }
        header h1 span { color: #00f2ff; }
        nav ul { list-style: none; display: flex; gap: 20px; }
        nav a { color: #fff; text-decoration: none; }
        nav a:hover { color: #00f2ff; }
        .container { flex: 1; display: flex; justify-content: center; align-items: center; padding: 20px; }
        .card { width: 100%; max-width: 420px; background: rgba(20,20,25,0.9); border: 1px solid rgba(255,255,255,0.1); border-radius: 16px; padding: 28px; }
        h2 { margin-bottom: 10px; }
        p { color: #95a2b8; margin-bottom: 18px; }
        label { display: block; margin-bottom: 8px; color: #cfdaf0; }
        input { width: 100%; padding: 12px; border-radius: 10px; border: 1px solid rgba(255,255,255,0.14); background: rgba(255,255,255,0.03); color: #fff; margin-bottom: 14px; }
        button { width: 100%; padding: 12px; border: none; border-radius: 10px; background: linear-gradient(135deg, #00f2ff, #7000ff); color: #fff; font-weight: 700; cursor: pointer; }
        .msg { margin-bottom: 12px; padding: 10px 12px; border-radius: 8px; font-size: 0.9rem; }
        .ok { background: rgba(0, 255, 157, 0.12); border: 1px solid rgba(0, 255, 157, 0.35); color: #8effcf; }
        .err { background: rgba(255, 80, 110, 0.12); border: 1px solid rgba(255, 80, 110, 0.35); color: #ff8ba1; }
    </style>
</head>
<body>
<header>
    <h1>Ace<span>Bank</span></h1>
    <nav>
        <ul>
            <li><a href="${pageContext.request.contextPath}/index.jsp">Index</a></li>
            <li><a href="${pageContext.request.contextPath}/loans">Loans</a></li>
            <li><a href="${pageContext.request.contextPath}/login.jsp">Login</a></li>
        </ul>
    </nav>
</header>

<div class="container">
    <div class="card">
        <h2>Reset Password</h2>
        <p>Enter your registered email. We will send a secure link to reset your password.</p>

        <% if ("success".equals(request.getParameter("status"))) { %>
        <div class="msg ok">Reset link sent successfully. Please check your inbox.</div>
        <% } else if ("failed".equals(request.getParameter("status"))) { %>
        <div class="msg err">Could not process request. Please verify your email and try again.</div>
        <% } %>

        <form action="${pageContext.request.contextPath}/forgot-password" method="post">
            <label for="email">Registered Email</label>
            <input id="email" type="email" name="email" required placeholder="you@example.com">
            <button type="submit">Send Recovery Mail</button>
        </form>
    </div>
</div>
</body>
</html>
