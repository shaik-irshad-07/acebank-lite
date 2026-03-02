<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- Add this at the top of your dashboard.jsp body --%>
<%
    String successMessage = (String) session.getAttribute("successMessage");
    if (successMessage != null) {
%>
<div class="alert alert-success" style="margin: 20px;">
    <i class="ri-checkbox-circle-line"></i>
    <%= successMessage %>
</div>
<%
        session.removeAttribute("successMessage"); // Remove after displaying
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Ace Bank - Features</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link href="https://cdn.jsdelivr.net/npm/remixicon/fonts/remixicon.css" rel="stylesheet">

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Segoe UI',sans-serif;
        }

        body{
            background:#0a0a0a;
            color:#fff;
            overflow-x:hidden;
        }

        /* Navbar */
        header{
            display:flex;
            justify-content:space-between;
            align-items:center;
            padding:25px 80px;
            background:rgba(10,10,10,0.8);
            backdrop-filter:blur(10px);
            border-bottom:1px solid rgba(255,255,255,0.05);
        }

        header h1{
            font-size:2rem;
            font-weight:800;
        }

        header h1 span{
            color:#00f2ff;
        }

        header nav a{
            color:#ccc;
            text-decoration:none;
            margin-left:30px;
            transition:0.3s;
        }

        header nav a:hover{
            color:#00f2ff;
        }

        /* Page Title */
        .page-title{
            text-align:center;
            padding:70px 20px 40px;
        }

        .page-title h2{
            font-size:3rem;
            margin-bottom:15px;
        }

        .page-title p{
            color:#888;
            max-width:600px;
            margin:auto;
        }

        /* Features Grid */
        .features-grid{
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(280px,1fr));
            gap:40px;
            padding:60px 80px;
        }

        .feature-card{
            background:rgba(255,255,255,0.03);
            padding:40px;
            border-radius:20px;
            border:1px solid rgba(255,255,255,0.05);
            transition:0.3s;
            text-align:center;
        }

        .feature-card:hover{
            transform:translateY(-10px);
            border-color:#00f2ff;
            box-shadow:0 0 30px rgba(0,242,255,0.2);
        }

        .feature-card i{
            font-size:2.5rem;
            color:#00f2ff;
            margin-bottom:20px;
            display:block;
        }

        .feature-card h3{
            margin-bottom:15px;
        }

        .feature-card p{
            color:#888;
            font-size:0.95rem;
            line-height:1.6;
        }

        /* CTA Section */
        .cta{
            text-align:center;
            padding:80px 20px;
        }

        .cta h2{
            font-size:2.5rem;
            margin-bottom:20px;
        }

        .cta a{
            padding:15px 40px;
            background:linear-gradient(135deg,#00f2ff,#7000ff);
            border-radius:30px;
            text-decoration:none;
            color:#fff;
            font-weight:600;
            transition:0.3s;
        }

        .cta a:hover{
            box-shadow:0 10px 30px rgba(0,242,255,0.4);
        }

        @media(max-width:900px){
            header{padding:20px 30px;}
            .features-grid{padding:40px 30px;}
            .page-title h2{font-size:2rem;}
        }
    </style>
</head>

<body>

<header>
    <h1>Ace<span>Bank</span></h1>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="login.jsp">Login</a>
        <a href="sign-up.jsp">Sign Up</a>
    </nav>
</header>

<section class="page-title">
    <h2>Powerful Banking Features</h2>
    <p>Everything you need to manage your money smarter, faster, and safer.</p>
</section>

<section class="features-grid">

    <div class="feature-card">
        <i class="ri-exchange-dollar-line"></i>
        <h3>Instant Transfers</h3>
        <p>Send money between Ace Bank users instantly with zero delay and full security.</p>
    </div>

    <div class="feature-card">
        <i class="ri-shield-check-line"></i>
        <h3>Advanced Security</h3>
        <p>AI-based fraud detection and encrypted transactions to protect your money 24/7.</p>
    </div>

    <div class="feature-card">
        <i class="ri-wallet-3-line"></i>
        <h3>Easy Withdrawals</h3>
        <p>Withdraw funds quickly and securely from your account anytime.</p>
    </div>

    <div class="feature-card">
        <i class="ri-bar-chart-line"></i>
        <h3>Transaction History</h3>
        <p>Track all deposits, transfers, and withdrawals with detailed history logs.</p>
    </div>

    <div class="feature-card">
        <i class="ri-bank-card-line"></i>
        <h3>Smart Account Management</h3>
        <p>Manage balance, update password, and control your account in one dashboard.</p>
    </div>

    <div class="feature-card">
        <i class="ri-customer-service-2-line"></i>
        <h3>24/7 Support</h3>
        <p>Dedicated support team always ready to assist you anytime, anywhere.</p>
    </div>

</section>

<section class="cta">
    <h2>Ready to Start Banking Smarter?</h2>
    <a href="sign-up.jsp">Open Your Account</a>
</section>

</body>
</html>