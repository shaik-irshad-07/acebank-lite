<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Loan Submitted | AceBank</title>
    <style>
        body { margin: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #0a0a0a; color: #fff; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .box { width: min(90%, 520px); background: rgba(20,20,25,0.9); border: 1px solid rgba(255,255,255,0.1); border-radius: 14px; padding: 28px; text-align: center; }
        h2 { margin-bottom: 10px; }
        p { color: #bfbfbf; margin-bottom: 20px; }
        a { display: inline-block; padding: 10px 16px; border-radius: 8px; background: linear-gradient(135deg, #00f2ff, #7000ff); color: #fff; text-decoration: none; }
    </style>
</head>
<body>
<div class="box">
    <h2>Loan Application Submitted</h2>
    <p>Your application is saved, mail sent successfully, and our team will reach out to you shortly.</p>
    <a href="${pageContext.request.contextPath}/loans">Back to Loans</a>
</div>
</body>
</html>
