<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Loans | AceBank</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background: #0a0a0a; color: #fff; min-height: 100vh; }
        header { display: flex; justify-content: space-between; align-items: center; padding: 20px 40px; background: rgba(20,20,25,0.9); border-bottom: 1px solid rgba(255,255,255,0.1); }
        header h1 span { color: #00f2ff; }
        nav ul { list-style: none; display: flex; gap: 20px; }
        nav a { color: #fff; text-decoration: none; }
        nav a:hover { color: #00f2ff; }
        .container { max-width: 1100px; margin: 40px auto; padding: 0 20px; }
        .title { margin-bottom: 30px; }
        .title h2 { font-size: 2rem; margin-bottom: 8px; }
        .title p { color: #a0a0a0; }
        .info-bar {
            margin: 0 0 24px;
            padding: 16px 18px;
            border-radius: 12px;
            background: rgba(0, 242, 255, 0.08);
            border: 1px solid rgba(0, 242, 255, 0.25);
        }
        .info-bar p { color: #c8f8ff; line-height: 1.6; font-size: 0.95rem; }
        .grid { display: grid; gap: 18px; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); }
        .card { background: rgba(20,20,25,0.9); border: 1px solid rgba(255,255,255,0.1); border-radius: 14px; padding: 20px; }
        .card img { width: 100%; height: 140px; object-fit: cover; border-radius: 10px; margin-bottom: 12px; border: 1px solid rgba(255,255,255,0.14); }
        .card h3 { margin-bottom: 10px; color: #00f2ff; }
        .meta { color: #bfbfbf; margin-bottom: 16px; font-size: 0.95rem; }
        .card a { display: inline-block; padding: 10px 16px; border-radius: 8px; background: linear-gradient(135deg, #00f2ff, #7000ff); color: #fff; text-decoration: none; }
        .promo {
            margin: 0 0 24px;
            padding: 16px 18px;
            border-radius: 12px;
            background: linear-gradient(135deg, rgba(112,0,255,0.18), rgba(0,242,255,0.12));
            border: 1px solid rgba(255,255,255,0.16);
        }
        .promo h3 { margin-bottom: 6px; color: #fff; }
        .promo p { color: #c3cdea; }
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
    <div class="title">
        <h2>All Loan Options</h2>
        <p>Select any loan to continue to the application form.</p>
    </div>
    <div class="info-bar">
        <p>AceBank loans are processed with secure verification, transparent interest rates, and no hidden charges. After you submit, our team reviews your profile and contacts you by email with next steps.</p>
    </div>
    <div class="promo">
        <h3>Need funds? Just one tap to apply.</h3>
        <p>Choose your loan type, fill the details, and our team will guide you quickly and securely.</p>
    </div>

    <div class="grid">
        <div class="card">
            <img src="https://images.unsplash.com/photo-1560518883-ce09059eeffa?auto=format&fit=crop&w=900&q=80" alt="Home loan">
            <h3>Home Loan</h3>
            <p class="meta">Rate: 8.0% | Up to 5,000,000</p>
            <a href="${pageContext.request.contextPath}/applyLoan?loanType=Home%20Loan">Apply</a>
        </div>

        <div class="card">
            <img src="https://images.unsplash.com/photo-1554224155-8d04cb21cd6c?auto=format&fit=crop&w=900&q=80" alt="Personal loan">
            <h3>Personal Loan</h3>
            <p class="meta">Rate: 10.0% | Up to 1,500,000</p>
            <a href="${pageContext.request.contextPath}/applyLoan?loanType=Personal%20Loan">Apply</a>
        </div>

        <div class="card">
            <img src="https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=900&q=80" alt="Education loan">
            <h3>Education Loan</h3>
            <p class="meta">Rate: 6.0% | Up to 2,000,000</p>
            <a href="${pageContext.request.contextPath}/applyLoan?loanType=Education%20Loan">Apply</a>
        </div>

        <div class="card">
            <img src="https://images.unsplash.com/photo-1493238792000-8113da705763?auto=format&fit=crop&w=900&q=80" alt="Car loan">
            <h3>Car Loan</h3>
            <p class="meta">Rate: 9.0% | Up to 1,000,000</p>
            <a href="${pageContext.request.contextPath}/applyLoan?loanType=Car%20Loan">Apply</a>
        </div>
    </div>
</div>
</body>
</html>
