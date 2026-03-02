<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us | AceBank</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background: #0a0a0a; color: #fff; min-height: 100vh; }
        header { display: flex; justify-content: space-between; align-items: center; padding: 20px 40px; background: rgba(20,20,25,0.9); border-bottom: 1px solid rgba(255,255,255,0.1); }
        header h1 span { color: #00f2ff; }
        nav ul { list-style: none; display: flex; gap: 20px; }
        nav a { color: #fff; text-decoration: none; }
        nav a:hover { color: #00f2ff; }
        .container { max-width: 760px; margin: 48px auto; padding: 0 20px; }
        .card { background: rgba(20,20,25,0.9); border: 1px solid rgba(255,255,255,0.1); border-radius: 14px; padding: 24px; }
        h2 { margin-bottom: 12px; }
        p { color: #bfbfbf; margin-bottom: 10px; line-height: 1.6; }
    </style>
</head>
<body>
<header>
    <h1>Ace<span>Bank</span></h1>
    <nav>
        <ul>
            <li><a href="${pageContext.request.contextPath}/index.jsp">Index</a></li>
            <li><a href="${pageContext.request.contextPath}/loans">Loans</a></li>
            <li><a href="${pageContext.request.contextPath}/contact-us.jsp">Contact Us</a></li>
            <li><a href="${pageContext.request.contextPath}/login.jsp">Login</a></li>
            <li><a href="${pageContext.request.contextPath}/sign-up.jsp">Sign Up</a></li>
        </ul>
    </nav>
</header>

<div class="container">
    <div class="card">
        <h2>Contact Us</h2>
        <p>Email: support@acebank.com</p>
        <p>Phone: +91 8125622399 </p>
        <p>Address: Hyderabad, Telanagan , Hitechcity </p>
        <p>For loan support, log in and apply from the Loans section.</p>
    </div>
</div>
</body>
</html>
