<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home | AceBank</title>
    <link href="https://cdn.jsdelivr.net/npm/remixicon/fonts/remixicon.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background: #0a0a0a;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .orb {
            position: fixed;
            border-radius: 50%;
            filter: blur(100px);
            z-index: 0;
            animation: float 8s ease-in-out infinite;
        }

        .orb-1 { width: 400px; height: 400px; background: #00f2ff; opacity: 0.1; top: -100px; left: -100px; }
        .orb-2 { width: 300px; height: 300px; background: #7000ff; opacity: 0.1; bottom: -50px; right: -50px; animation-delay: 2s; }

        @keyframes float {
            0%, 100% { transform: translate(0, 0); }
            50% { transform: translate(30px, 50px); }
        }

        /* Navbar */
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 50px;
            background: rgba(20, 20, 25, 0.9);
            border-bottom: 1px solid rgba(255,255,255,0.1);
            position: relative;
            z-index: 10;
        }

        header h1 { color: #fff; font-size: 1.8rem; }
        header h1 span { color: #00f2ff; }
        header nav ul { display: flex; list-style: none; gap: 30px; align-items: center; }
        header nav a { color: #fff; text-decoration: none; font-size: 0.95rem; transition: 0.3s; }
        header nav a:hover { color: #00f2ff; }

        .logout-btn {
            padding: 8px 20px;
            background: rgba(255, 42, 109, 0.1);
            border: 1px solid rgba(255, 42, 109, 0.3);
            border-radius: 20px;
            color: #ff2a6d !important;
        }

        .logout-btn:hover {
            background: #ff2a6d;
            color: #fff !important;
        }

        /* Main Container */
        .dashboard {
            padding: 40px 50px;
            position: relative;
            z-index: 1;
            max-width: 1400px;
            margin: 0 auto;
            width: 100%;
        }

        .welcome-section {
            margin-bottom: 40px;
        }

        .welcome-section h1 {
            font-size: 2.5rem;
            color: #fff;
            margin-bottom: 10px;
        }

        .acc-badge {
            display: inline-block;
            background: rgba(0, 242, 255, 0.1);
            border: 1px solid rgba(0, 242, 255, 0.3);
            padding: 8px 16px;
            border-radius: 8px;
            font-family: monospace;
            color: #00f2ff;
        }

        /* Grid Layout */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }

        /* Cards */
        .card {
            background: rgba(20, 20, 25, 0.85);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 20px;
            padding: 30px;
            transition: all 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            border-color: rgba(0, 242, 255, 0.3);
            box-shadow: 0 10px 40px rgba(0,0,0,0.3);
        }

        .card h3 {
            color: #888;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 15px;
        }

        /* Balance Card */
        .balance-card {
            grid-column: span 2;
            background: linear-gradient(135deg, rgba(112, 0, 255, 0.2), rgba(0, 242, 255, 0.1));
            border: 1px solid rgba(0, 242, 255, 0.3);
        }

        .balance-amount {
            font-size: 3rem;
            font-weight: 800;
            color: #fff;
            text-shadow: 0 0 30px rgba(0, 242, 255, 0.3);
        }

        .balance-label {
            color: #00ff9d;
            font-size: 0.9rem;
        }

        /* Form Inputs */
        .card input {
            width: 100%;
            padding: 14px 16px;
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 10px;
            color: #fff;
            font-size: 0.95rem;
            outline: none;
            transition: all 0.3s;
            margin-bottom: 15px;
        }

        .card input:focus {
            border-color: #00f2ff;
            box-shadow: 0 0 15px rgba(0, 242, 255, 0.2);
            background: rgba(0, 242, 255, 0.05);
        }

        .card input::placeholder {
            color: rgba(255,255,255,0.3);
        }

        /* Buttons */
        .card button {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-size: 0.85rem;
        }

        .btn-deposit { background: linear-gradient(90deg, #00ff9d, #00cc7a); color: #000; }
        .btn-withdraw { background: linear-gradient(90deg, #ff2a6d, #ff4d7a); color: #fff; }
        .btn-transfer { background: linear-gradient(90deg, #7000ff, #00f2ff); color: #fff; }

        .card button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(0,0,0,0.3);
        }

        .loan-card {
            background: linear-gradient(135deg, #ffffff, #eef4ff);
            border: 1px solid #cfddff;
            box-shadow: 0 10px 24px rgba(35, 97, 255, 0.15);
        }

        .loan-card h3 {
            color: #1f3f85;
            font-size: 1.1rem;
            text-transform: none;
            letter-spacing: 0;
            margin-bottom: 8px;
        }

        .loan-card p {
            color: #395181;
            margin-bottom: 16px;
            font-size: 0.95rem;
        }

        .loan-btn {
            display: inline-block;
            padding: 11px 18px;
            border-radius: 10px;
            text-decoration: none;
            color: #fff;
            background: linear-gradient(135deg, #0a66ff, #3a8dff);
            font-weight: 700;
            transition: all 0.25s ease;
        }

        .loan-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 16px rgba(10, 102, 255, 0.35);
        }

        /* Transfer Form Grid */
        .transfer-form {
            display: grid;
            grid-template-columns: 1fr 1fr auto;
            gap: 15px;
            align-items: end;
        }

        /* Transactions Table */
        .transactions-section {
            background: rgba(20, 20, 25, 0.85);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 20px;
            padding: 30px;
        }

        .transactions-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        .transactions-header h3 {
            color: #fff;
            font-size: 1.3rem;
        }

        .btn-download {
            background: transparent;
            border: 1px solid rgba(255,255,255,0.2);
            color: #888;
            padding: 8px 16px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 0.85rem;
            transition: all 0.3s;
        }

        .btn-download:hover {
            border-color: #00f2ff;
            color: #00f2ff;
        }

        /* Table Styling */
        .tx-table {
            width: 100%;
            border-collapse: collapse;
        }

        .tx-table th {
            text-align: left;
            padding: 15px;
            color: #00f2ff;
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        .tx-table td {
            padding: 15px;
            border-bottom: 1px solid rgba(255,255,255,0.05);
            color: #888;
            font-size: 0.9rem;
        }

        .tx-table tr:hover td {
            background: rgba(255,255,255,0.02);
            color: #fff;
        }

        /* Transaction Badges */
        .badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
        }

        .badge-deposit {
            background: rgba(0, 255, 157, 0.15);
            color: #00ff9d;
            border: 1px solid rgba(0, 255, 157, 0.3);
        }

        .badge-withdraw {
            background: rgba(255, 42, 109, 0.15);
            color: #ff2a6d;
            border: 1px solid rgba(255, 42, 109, 0.3);
        }

        .badge-transfer {
            background: rgba(0, 242, 255, 0.15);
            color: #00f2ff;
            border: 1px solid rgba(0, 242, 255, 0.3);
        }

        .amount-positive { color: #00ff9d; font-weight: 600; }
        .amount-negative { color: #ff2a6d; font-weight: 600; }

        /* API Widgets */
        .api-widgets {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .api-card {
            background: rgba(20, 20, 25, 0.85);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 16px;
            padding: 20px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .api-card i {
            font-size: 2rem;
        }

        .api-card .currency-icon { color: #00f2ff; }

        .api-card h4 {
            color: #888;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 5px;
        }

        .api-card .value {
            color: #fff;
            font-size: 1.3rem;
            font-weight: 600;
        }

        /* Responsive */
        @media (max-width: 768px) {
            header { padding: 20px 25px; }
            .dashboard { padding: 30px 25px; }
            .balance-card { grid-column: span 1; }
            .transfer-form { grid-template-columns: 1fr; }
            .welcome-section h1 { font-size: 2rem; }
        }
    </style>
</head>

<body>
<!-- Background Orbs -->
<div class="orb orb-1"></div>
<div class="orb orb-2"></div>

<!-- Navbar -->
<header>
    <h1>Ace<span>Bank</span></h1>
    <nav>
        <ul>
            <li><a href="${pageContext.request.contextPath}/index.jsp">Index</a></li>
            <li><a href="${pageContext.request.contextPath}/loans">Loans</a></li>
        </ul>
    </nav>
</header>

<!-- Dashboard -->
<div class="dashboard">

    <!-- Welcome Section -->
    <div class="welcome-section">
        <h1>Hello, ${sessionScope.firstName}</h1>
        <p>Account: <span class="acc-badge">${sessionScope.accountNumber}</span></p>
    </div>

    <!-- API Widgets (Currency Only) -->
    <div class="api-widgets">
        <!-- Currency Widget -->
        <div class="api-card">
            <i class="ri-exchange-dollar-line currency-icon"></i>
            <div>
                <h4>USD to INR</h4>
                <div class="value" id="currency-rate">Loading...</div>
            </div>
        </div>
    </div>

    <!-- Dashboard Grid -->
    <div class="dashboard-grid">

        <!-- 1. Balance Card -->
        <div class="card balance-card">
            <h3>Total Balance</h3>
            <div class="balance-amount">₹ <span id="balance-counter">${sessionScope.balance}</span></div>
            <p class="balance-label"><i class="ri-check-double-line"></i> Available for withdrawal</p>
        </div>

        <!-- 2. Deposit Card -->
        <div class="card">
            <h3 style="color: #00ff9d;"><i class="ri-add-circle-line"></i> Quick Deposit</h3>
            <form action="home" method="post">
                <input type="text" name="deposit" placeholder="Amount to Add (₹)"
                       pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required>
                <button type="submit" class="btn-deposit">
                    <i class="ri-add-line"></i> Add to Balance
                </button>
            </form>
        </div>

        <!-- 3. Withdraw Card -->
        <div class="card">
            <h3 style="color: #ff2a6d;"><i class="ri-download-2-line"></i> Withdraw Money</h3>
            <form action="home" method="post">
                <input type="text" name="withdraw" placeholder="Amount to Withdraw (₹)"
                       pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required>
                <button type="submit" class="btn-withdraw">
                    <i class="ri-download-line"></i> Withdraw Now
                </button>
            </form>
        </div>

        <!-- 4. Transfer Card -->
        <div class="card" style="grid-column: span 2;">
            <h3 style="color: #00f2ff;"><i class="ri-send-plane-line"></i> Send Money</h3>
            <form action="home" method="post" class="transfer-form">
                <input type="text" name="toAccount" placeholder="Recipient Account No" required>
                <input type="text" name="toAmount" placeholder="Amount (₹)"
                       pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required>
                <button type="submit" class="btn-transfer">
                    <i class="ri-send-plane-fill"></i> Transfer
                </button>
            </form>
        </div>
        <div class="card loan-card">
            <h3>🏦 Apply for Loan</h3>
            <p>Need funds? Apply instantly.</p>
            <a href="${pageContext.request.contextPath}/loans" class="loan-btn">Apply Now</a>
        </div>

    </div>

    <!-- Transactions Table -->
    <section class="transactions-section">
        <div class="transactions-header">
            <h3><i class="ri-history-line"></i> Recent Transactions</h3>
            <button class="btn-download">
                <i class="ri-download-2-line"></i> Download CSV
            </button>
        </div>

        <table class="tx-table">
            <thead>
            <tr>
                <th>Date</th>
                <th>Type</th>
                <th>Reference</th>
                <th>Amount</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="tx" items="${sessionScope.transactionDetailsList}">
                <tr>
                    <td>${tx.createdAt()}</td>

                    <td>
                                <span class="badge badge-${tx.txType().toLowerCase()}">
                                        ${tx.txType()}
                                </span>
                    </td>

                    <td>
                        <c:choose>
                            <c:when test="${tx.txType() == 'TRANSFER'}">
                                ${tx.senderAccount() == sessionScope.accountNumber ? 'To ' : 'From '}
                                ${tx.senderAccount() == sessionScope.accountNumber ? tx.receiverAccount() : tx.senderAccount()}
                            </c:when>
                            <c:otherwise>
                                ${tx.remark()}
                            </c:otherwise>
                        </c:choose>
                    </td>

                    <td>
                        <c:choose>
                            <c:when test="${tx.txType() == 'DEPOSIT'}">
                                <span class="amount-positive">+ ₹${tx.amount()}</span>
                            </c:when>
                            <c:when test="${tx.txType() == 'WITHDRAW'}">
                                <span class="amount-negative">- ₹${tx.amount()}</span>
                            </c:when>
                            <c:otherwise>
                                ₹${tx.amount()}
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </section>

</div>
<script>
    fetch('https://api.exchangerate-api.com/v4/latest/USD')
        .then(res => res.json())
        .then(data => {
            const rate = data && data.rates && data.rates.INR ? data.rates.INR : null;
            document.getElementById('currency-rate').innerText = rate ? ('₹' + rate) : '₹--';
        })
        .catch(() => {
            document.getElementById('currency-rate').innerText = '₹--';
        });
</script>
</body>
</html>
