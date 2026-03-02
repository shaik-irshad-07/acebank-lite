<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ace Bank - Banking Made Easy</title>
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
            color: #fff;
            min-height: 100vh;
            overflow-x: hidden;
        }

        /* Animated Background Orbs */
        .orb {
            position: fixed;
            border-radius: 50%;
            filter: blur(100px);
            z-index: 0;
            animation: float 10s ease-in-out infinite;
        }

        .orb-1 {
            width: 500px;
            height: 500px;
            background: #00f2ff;
            opacity: 0.12;
            top: -150px;
            left: -150px;
        }

        .orb-2 {
            width: 400px;
            height: 400px;
            background: #7000ff;
            opacity: 0.12;
            bottom: -100px;
            right: -100px;
            animation-delay: 2s;
        }

        @keyframes float {
            0%, 100% { transform: translate(0, 0); }
            50% { transform: translate(40px, 60px); }
        }

        /* Navbar */
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 25px 80px;
            position: relative;
            z-index: 10;
            background: rgba(10, 10, 10, 0.8);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(255,255,255,0.05);
        }

        header h1 {
            font-size: 2rem;
            font-weight: 800;
            letter-spacing: -1px;
        }

        header h1 span {
            color: #00f2ff;
        }

        header nav ul {
            display: flex;
            list-style: none;
            gap: 35px;
            align-items: center;
        }

        header nav a {
            color: #ccc;
            text-decoration: none;
            font-size: 0.95rem;
            transition: 0.3s;
        }

        header nav a:hover {
            color: #00f2ff;
        }

        .btn-nav {
            padding: 10px 25px;
            border: 1px solid #00f2ff;
            border-radius: 25px;
            color: #00f2ff !important;
        }

        .btn-nav:hover {
            background: #00f2ff;
            color: #000 !important;
            box-shadow: 0 0 20px rgba(0, 242, 255, 0.4);
        }

        /* Hero Section */
        .hero {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 80px 80px;
            position: relative;
            z-index: 10;
            min-height: calc(100vh - 100px);
        }

        .hero-content {
            max-width: 600px;
        }

        .hero-tag {
            display: inline-block;
            background: rgba(0, 242, 255, 0.1);
            border: 1px solid rgba(0, 242, 255, 0.3);
            padding: 8px 18px;
            border-radius: 20px;
            font-size: 0.85rem;
            color: #00f2ff;
            margin-bottom: 25px;
        }

        .hero h1 {
            font-size: 4rem;
            line-height: 1.1;
            margin-bottom: 25px;
            font-weight: 800;
        }

        .hero h1 span {
            background: linear-gradient(90deg, #00f2ff, #7000ff);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero p {
            color: #888;
            font-size: 1.1rem;
            line-height: 1.7;
            margin-bottom: 40px;
        }

        .hero-buttons {
            display: flex;
            gap: 20px;
        }

        .btn-primary {
            padding: 16px 35px;
            background: linear-gradient(135deg, #00f2ff, #7000ff);
            border: none;
            border-radius: 30px;
            color: #fff;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: 0.3s;
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(0, 242, 255, 0.4);
        }

        .btn-secondary {
            padding: 16px 35px;
            background: transparent;
            border: 1px solid rgba(255,255,255,0.2);
            border-radius: 30px;
            color: #fff;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            transition: 0.3s;
        }

        .btn-secondary:hover {
            border-color: #00f2ff;
            color: #00f2ff;
        }

        .hero-image {
            flex: 1;
            display: flex;
            justify-content: center;
        }

        .hero-image img {
            width: 100%;
            max-width: 550px;
            animation: float 6s ease-in-out infinite;
            filter: drop-shadow(0 0 30px rgba(0, 242, 255, 0.2));
        }

        /* Features Strip */
        .features {
            display: flex;
            justify-content: space-around;
            padding: 40px 80px;
            background: rgba(255,255,255,0.02);
            border-top: 1px solid rgba(255,255,255,0.05);
            position: relative;
            z-index: 10;
        }

        .feature-item {
            text-align: center;
            color: #888;
        }

        .feature-item i {
            font-size: 1.8rem;
            color: #00f2ff;
            margin-bottom: 10px;
            display: block;
        }

        /* Responsive */
        @media (max-width: 900px) {
            header { padding: 20px 30px; }
            .hero { flex-direction: column; padding: 50px 30px; text-align: center; }
            .hero h1 { font-size: 2.5rem; }
            .hero-buttons { justify-content: center; }
            .features { flex-wrap: wrap; gap: 30px; }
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
            <li><a href="${pageContext.request.contextPath}/contact-us.jsp">Contact Us</a></li>
            <li><a href="${pageContext.request.contextPath}/login.jsp">Login</a></li>
            <li><a href="${pageContext.request.contextPath}/sign-up.jsp" class="btn-nav">Sign Up</a></li>
        </ul>
    </nav>
</header>

<!-- Hero Section -->
<section class="hero">
    <div class="hero-content">
        <span class="hero-tag">🚀 Trusted by 2M+ Users</span>
        <h1>Banking Made <span>Easy</span></h1>
        <p>Join over 40,000 people who open an Ace Bank account every week. Manage, spend, and save your money with ease using our AI-powered banking system.</p>
        <div class="hero-buttons">
            <a href="sign-up.jsp" class="btn-primary">
                Open Account <i class="ri-arrow-right-line"></i>
            </a>
            <a href="features.jsp" class="btn-secondary">View Features</a>
        </div>
    </div>
    <div class="hero-image">
        <img src="${pageContext.request.contextPath}/assets/images/bank_hero.svg" alt="Ace Bank Illustration">
    </div>
</section>

<!-- Features Strip -->
<div class="features">
    <div class="feature-item">
        <i class="ri-shield-check-line"></i>
        <span>Secure Banking</span>
    </div>
    <div class="feature-item">
        <i class="ri-speed-line"></i>
        <span>Instant Transfer</span>
    </div>
    <div class="feature-item">
        <i class="ri-bank-line"></i>
        <span>High Interest</span>
    </div>
    <div class="feature-item">
        <i class="ri-customer-service-line"></i>
        <span>24/7 Support</span>
    </div>
</div>

<!-- Live Currency API -->
<div style="position: fixed; bottom: 20px; right: 20px; background: rgba(20,20,25,0.9); padding: 15px 20px; border-radius: 12px; border: 1px solid rgba(255,255,255,0.1); z-index: 100;">
    <p style="color: #888; font-size: 0.75rem; margin-bottom: 5px;">💱 USD to INR</p>
    <h4 id="currency-rate" style="color: #00f2ff;">Loading...</h4>
</div>

<script>
    // Currency API
    fetch('https://api.exchangerate-api.com/v4/latest/USD')
        .then(res => res.json())
        .then(data => {
            document.getElementById('currency-rate').innerText = '₹' + data.rates.INR;
        })
        .catch(() => {
            document.getElementById('currency-rate').innerText = '₹83.50';
        });
</script>

</body>
</html>
