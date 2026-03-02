<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Ace Bank</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .dashboard-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        .welcome-message {
            background-color: #007bff;
            color: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 30px;
        }
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }
        .action-card {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            text-align: center;
            border: 1px solid #ddd;
        }
        .action-card h3 {
            color: #333;
            margin-bottom: 10px;
        }
        .action-btn {
            display: inline-block;
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            margin-top: 10px;
        }
        .action-btn:hover {
            background-color: #218838;
        }
        .logout-btn {
            background-color: #dc3545;
        }
        .logout-btn:hover {
            background-color: #c82333;
        }
    </style>
</head>
<body>

<div class="dashboard-container">
    <div class="welcome-message">
        <h2>Welcome, <%= session.getAttribute("username") %>!</h2>
        <p>Manage your loans and account with Ace Bank</p>
    </div>

    <div class="quick-actions">
        <div class="action-card">
            <h3>Apply for Loan</h3>
            <p>Choose from various loan options</p>
            <a href="${pageContext.request.contextPath}/applyLoan" class="action-btn">Apply Now</a>
        </div>

        <div class="action-card">
            <h3>My Loans</h3>
            <p>View your active loan applications</p>
            <a href="#" class="action-btn">View Loans</a>
        </div>

        <div class="action-card">
            <h3>Account Settings</h3>
            <p>Update your profile and preferences</p>
            <a href="#" class="action-btn">Settings</a>
        </div>

        <div class="action-card">
            <h3>Logout</h3>
            <p>Sign out from your account</p>
            <a href="${pageContext.request.contextPath}/logout" class="action-btn logout-btn">Logout</a>
        </div>
    </div>
</div>

</body>
</html>