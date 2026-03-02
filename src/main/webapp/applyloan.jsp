<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apply Loan | AceBank</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background: #0a0a0a; color: #fff; min-height: 100vh; }
        header { display: flex; justify-content: space-between; align-items: center; padding: 20px 40px; background: rgba(20,20,25,0.9); border-bottom: 1px solid rgba(255,255,255,0.1); }
        header h1 span { color: #00f2ff; }
        nav ul { list-style: none; display: flex; gap: 20px; }
        nav a { color: #fff; text-decoration: none; }
        nav a:hover { color: #00f2ff; }
        .wrap { max-width: 760px; margin: 32px auto; padding: 0 20px; }
        .card { background: rgba(20,20,25,0.88); border: 1px solid rgba(255,255,255,0.1); border-radius: 16px; padding: 26px; box-shadow: 0 20px 45px rgba(0,0,0,0.45); }
        h2 { margin-bottom: 14px; }
        .hint { color: #9eaec5; margin-bottom: 18px; }
        .err { color: #ff6b80; margin-bottom: 12px; }
        label { display: block; margin-bottom: 8px; color: #cfdaf0; font-weight: 600; }
        input, select, textarea { width: 100%; padding: 12px; margin-bottom: 14px; border-radius: 10px; border: 1px solid rgba(255,255,255,0.15); background: rgba(255,255,255,0.03); color: #fff; }
        textarea { min-height: 90px; resize: vertical; }
        input:focus, select:focus, textarea:focus { outline: none; border-color: #00f2ff; box-shadow: 0 0 0 3px rgba(0, 242, 255, 0.18); }
        button { width: 100%; padding: 13px; border: none; border-radius: 10px; cursor: pointer; background: linear-gradient(135deg, #00f2ff, #7000ff); color: #fff; font-weight: 700; }
    </style>
</head>
<body>
<header>
    <h1>Ace<span>Bank</span></h1>
    <nav>
        <ul>
            <li><a href="${pageContext.request.contextPath}/index.jsp">Index</a></li>
            <li><a href="${pageContext.request.contextPath}/loans">Loans</a></li>
        </ul>
    </nav>
</header>

<div class="wrap">
    <div class="card">
        <h2>Loan Application Form</h2>
        <p class="hint">Selected loan: <strong>${requestScope.loanType}</strong></p>

        <% if ("true".equals(request.getParameter("error"))) { %>
        <p class="err">Loan application failed. Please try again.</p>
        <% } %>

        <form action="${pageContext.request.contextPath}/applyLoan" method="post">
            <label for="applicantName">Full Name</label>
            <input id="applicantName" type="text" name="applicantName"
                   value="${requestScope.applicantName}" required placeholder="Enter full name">

            <label for="email">Email</label>
            <input id="email" type="email" name="email"
                   value="${requestScope.email}" required placeholder="Enter email">

            <label for="address">Address</label>
            <textarea id="address" name="address" required placeholder="Enter full address"></textarea>

            <label for="aadhaarNo">Aadhaar Number</label>
            <input id="aadhaarNo" type="text" name="aadhaarNo" pattern="[0-9]{12}" maxlength="12"
                   inputmode="numeric" required placeholder="12 digit Aadhaar number">

            <label for="purpose">Purpose of Loan</label>
            <textarea id="purpose" name="purpose" required placeholder="Example: Home renovation, education fees, business expansion"></textarea>

            <label for="loanType">Loan Type</label>
            <select id="loanType" name="loanType" required>
                <option value="Personal Loan" <%= "Personal Loan".equals(request.getAttribute("loanType")) ? "selected" : "" %>>Personal Loan</option>
                <option value="Home Loan" <%= "Home Loan".equals(request.getAttribute("loanType")) ? "selected" : "" %>>Home Loan</option>
                <option value="Car Loan" <%= "Car Loan".equals(request.getAttribute("loanType")) ? "selected" : "" %>>Car Loan</option>
                <option value="Education Loan" <%= "Education Loan".equals(request.getAttribute("loanType")) ? "selected" : "" %>>Education Loan</option>
            </select>

            <label for="amount">Amount</label>
            <input id="amount" type="number" min="1000" name="amount" required placeholder="Enter amount">

            <button type="submit">Apply Now</button>
        </form>
    </div>
</div>
</body>
</html>
