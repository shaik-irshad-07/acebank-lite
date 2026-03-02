<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up | AceBank</title>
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

        .orb-1 { width: 400px; height: 400px; background: #00f2ff; opacity: 0.15; top: -100px; left: -100px; }
        .orb-2 { width: 300px; height: 300px; background: #7000ff; opacity: 0.15; bottom: -50px; right: -50px; animation-delay: 2s; }

        @keyframes float {
            0%, 100% { transform: translate(0, 0); }
            50% { transform: translate(30px, 50px); }
        }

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
        header nav ul { display: flex; list-style: none; gap: 30px; }
        header nav a { color: #fff; text-decoration: none; font-size: 0.95rem; transition: 0.3s; }
        header nav a:hover { color: #00f2ff; }

        .container {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
            position: relative;
            z-index: 1;
        }

        .signup-card {
            background: rgba(20, 20, 25, 0.85);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 24px;
            padding: 40px;
            width: 100%;
            max-width: 500px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.5);
            position: relative;
        }

        .signup-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(90deg, transparent, #00f2ff, transparent);
        }

        .signup-card h2 { color: #fff; text-align: center; font-size: 2rem; margin-bottom: 8px; }
        .signup-card > p { color: #888; text-align: center; margin-bottom: 30px; font-size: 0.9rem; }

        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-bottom: 15px; }

        .form-group { margin-bottom: 18px; }
        .form-group label { display: block; color: #00f2ff; font-size: 0.75rem; font-weight: 600; margin-bottom: 8px; letter-spacing: 1px; text-transform: uppercase; }
        .form-group input { width: 100%; padding: 14px 16px; background: rgba(255,255,255,0.03); border: 1px solid rgba(255,255,255,0.1); border-radius: 12px; color: #fff; font-size: 0.95rem; outline: none; transition: all 0.3s; }
        .form-group input:focus { border-color: #00f2ff; box-shadow: 0 0 20px rgba(0, 242, 255, 0.2); background: rgba(0, 242, 255, 0.05); }
        .form-group input::placeholder { color: rgba(255,255,255,0.3); }

        .btn-submit { width: 100%; padding: 16px; background: linear-gradient(135deg, #00f2ff, #7000ff); border: none; border-radius: 12px; color: #fff; font-size: 1rem; font-weight: 600; cursor: pointer; transition: all 0.3s; text-transform: uppercase; letter-spacing: 1px; margin-top: 10px; }
        .btn-submit:hover { transform: translateY(-2px); box-shadow: 0 10px 30px rgba(0, 242, 255, 0.4); }

        .login-footer { text-align: center; margin-top: 25px; color: #888; font-size: 0.9rem; }
        .login-footer a { color: #00f2ff; text-decoration: none; font-weight: 600; }

        /* Joke Widget */
        .joke-widget {
            margin-top: 25px;
            padding: 20px;
            background: rgba(255,255,255,0.03);
            border-radius: 12px;
            border: 1px solid rgba(255,255,255,0.05);
            text-align: center;
        }

        .joke-widget p {
            color: #00f2ff;
            font-size: 0.75rem;
            font-weight: 600;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .joke-text {
            color: #fff;
            font-style: italic;
            font-size: 0.95rem;
            line-height: 1.5;
        }

        @media (max-width: 500px) { .form-grid { grid-template-columns: 1fr; } }
    </style>
</head>

<body>
<div class="orb orb-1"></div>
<div class="orb orb-2"></div>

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
    <div class="signup-card">
        <h2>Create Account</h2>
        <p>Join the future of banking today.</p>

        <form action="signup" method="POST">
            <div class="form-grid">
                <div class="form-group">
                    <label for="firstName">First Name</label>
                    <input type="text" id="firstName" name="firstName" required placeholder="First Name">
                </div>
                <div class="form-group">
                    <label for="lastName">Last Name</label>
                    <input type="text" id="lastName" name="lastName" required placeholder="Last Name">
                </div>
            </div>

            <div class="form-group">
                <label for="aadharNumber">Aadhar Number</label>
                <input type="text" id="aadharNumber" name="aadharNumber" required placeholder="12 Digits" maxlength="12">
            </div>

            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" required placeholder="john@example.com">
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required placeholder="Min. 10 characters" minlength="10">
            </div>

            <button type="submit" class="btn-submit">
                <i class="ri-user-add-line"></i> Create Account
            </button>
        </form>

        <div class="login-footer">
            Already have an account? <a href="login.jsp">Login Here</a>
        </div>

        <!-- JOKE API WIDGET -->
        <div class="joke-widget">
            <p>💡 Daily Dose of Laugh</p>
            <span id="joke-text" class="joke-text">Loading joke...</span>
        </div>

    </div>
</div>

<!-- Joke API Script -->
<script>
    fetch('https://v2.jokeapi.dev/joke/Any?type=single')
        .then(res => res.json())
        .then(data => {
            document.getElementById('joke-text').innerText = data.joke;
        })
        .catch(err => {
            document.getElementById('joke-text').innerText = "Why do programmers prefer dark mode? Because light attracts bugs!";
        });
</script>

</body>
</html>
