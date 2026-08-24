<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page import="java.util.List" %>
<%@ page import="lk.dexter.ee.bank.entity.Account" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JTA Bank | Withdraw</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Google Fonts: Inter -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Animate.css Library -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

    <style>
        :root {
            --primary-blue: #2563eb;
            --dark-navy: #0f172a;
            --slate-bg: #f8fafc;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: radial-gradient(circle at top right, rgba(37, 99, 235, 0.08), transparent 50%),
            radial-gradient(circle at bottom left, rgba(15, 23, 42, 0.05), transparent 50%),
            var(--slate-bg);
            color: #334155;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            overflow-x: hidden;
        }

        /* Top Navigation Bar */
        .navbar-custom {
            background-color: var(--dark-navy) !important;
            padding: 0.85rem 0;
        }

        .navbar-brand {
            font-weight: 800;
            font-size: 1.5rem;
            letter-spacing: -0.5px;
        }

        .nav-link {
            font-weight: 500;
            font-size: 0.95rem;
            color: #94a3b8 !important;
            padding: 0.5rem 1rem !important;
            border-radius: 8px;
            transition: all 0.2s ease;
        }

        .nav-link:hover {
            color: #ffffff !important;
            background-color: rgba(255, 255, 255, 0.05);
        }

        .nav-link.active {
            color: #ffffff !important;
            background-color: rgba(37, 99, 235, 0.2);
            font-weight: 600;
        }

        /* Main Card */
        .withdraw-card {
            background: #ffffff;
            width: 100%;
            max-width: 480px;
            border-radius: 24px;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.1);
            border: 1px solid #e2e8f0;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .withdraw-card:hover {
            box-shadow: 0 30px 60px -10px rgba(15, 23, 42, 0.15);
        }

        /* Form Controls */
        .input-group-text {
            background-color: #f8fafc;
            border-color: #cbd5e1;
            color: #64748b;
            border-top-left-radius: 12px;
            border-bottom-left-radius: 12px;
        }

        .form-control, .form-select {
            border-color: #cbd5e1;
            border-top-right-radius: 12px;
            border-bottom-right-radius: 12px;
            padding: 12px 14px;
            font-size: 0.95rem;
            transition: all 0.25s ease-in-out;
        }

        .form-select {
            border-radius: 0 12px 12px 0;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--primary-blue);
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.12);
        }

        .input-group:focus-within .input-group-text {
            border-color: var(--primary-blue);
            color: var(--primary-blue);
            background-color: #eff6ff;
        }

        /* Action Button */
        .btn-primary-action {
            background: linear-gradient(135deg, #2563eb 0%, #1d4ed8 100%);
            color: #ffffff;
            border: none;
            border-radius: 12px;
            padding: 12px;
            font-weight: 600;
            font-size: 1rem;
            box-shadow: 0 4px 14px rgba(37, 99, 235, 0.3);
            transition: all 0.3s ease;
        }

        .btn-primary-action:hover {
            color: #ffffff;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.45);
        }

        .btn-primary-action:active {
            transform: translateY(0);
        }

        /* Alert Box */
        .custom-alert {
            border-radius: 12px;
            border: 1px solid #fecaca;
            background-color: #fef2f2;
            color: #991b1b;
        }

        /* Footer */
        footer {
            background-color: var(--dark-navy);
            color: #94a3b8;
        }
    </style>
</head>
<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-dark navbar-custom shadow-sm animate__animated animate__fadeInDown">
    <div class="container">
        <a class="navbar-brand text-white d-inline-flex align-items-center gap-2" href="dashboard">
            <i class="bi bi-bank text-primary fs-3"></i> JTA Bank
        </a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto gap-1 align-items-lg-center">
                <li class="nav-item"><a class="nav-link" href="dashboard"><i class="bi bi-house me-1"></i> Home</a></li>
                <li class="nav-item"><a class="nav-link" href="deposit"><i class="bi bi-arrow-down-circle me-1"></i> Deposit</a></li>
                <li class="nav-item"><a class="nav-link active" href="withdraw"><i class="bi bi-arrow-up-circle me-1"></i> Withdraw</a></li>
                <li class="nav-item"><a class="nav-link" href="transferConfirmed"><i class="bi bi-arrow-left-right me-1"></i> Transfer</a></li>
                <li class="nav-item"><a class="nav-link" href="create-account"><i class="bi bi-plus-circle me-1"></i> Create Account</a></li>
                <li class="nav-item ms-lg-2">
                    <a class="nav-link text-danger fw-semibold px-3 py-1 bg-danger bg-opacity-10 rounded-pill" href="logout">
                        <i class="bi bi-box-arrow-right me-1"></i> Logout
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Main Container -->
<main class="flex-grow-1 d-flex align-items-center justify-content-center p-3 py-5">
    <div class="withdraw-card p-4 p-sm-5 animate__animated animate__fadeInUp">

        <div class="text-center mb-4">
            <span class="badge bg-primary-subtle text-primary px-3 py-2 rounded-pill fw-semibold mb-2">
                <i class="bi bi-arrow-up-circle me-1"></i> Cash Withdrawal
            </span>
            <h1 class="h3 fw-bold text-dark mb-1">Withdraw Money</h1>
            <p class="text-muted small">Select an account and specify the withdrawal amount</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
        <!-- Shake Animation for Error Alert -->
        <div class="alert custom-alert py-2.5 px-3 mb-4 text-center small animate__animated animate__shakeX d-flex align-items-center justify-content-center gap-2" role="alert">
            <i class="bi bi-exclamation-triangle-fill fs-6"></i>
            <div><%= request.getAttribute("error") %></div>
        </div>
        <% } %>

        <form action="withdraw" method="post">

            <div class="mb-3">
                <label for="accountNo" class="form-label fw-semibold text-secondary small">Select Account</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-wallet2"></i></span>
                    <select id="accountNo" name="accountNo" class="form-select" required>
                        <option value="" disabled selected>Select Account</option>
                        <c:forEach var="account" items="${requestScope.accounts}">
                            <option value="${account.accNo}">${account.accNo}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>

            <div class="mb-4">
                <label for="amount" class="form-label fw-semibold text-secondary small">Withdrawal Amount</label>
                <div class="input-group">
                    <span class="input-group-text fw-bold text-primary">LKR</span>
                    <input type="number" step="0.01" min="0.01" id="amount" name="amount" class="form-control" placeholder="0.00" required>
                </div>
            </div>

            <button type="submit" class="btn btn-primary-action w-100 d-flex align-items-center justify-content-center gap-2">
                <i class="bi bi-cash-stack"></i> Withdraw Funds
            </button>

        </form>

    </div>
</main>

<!-- Footer -->
<footer class="py-4 mt-auto">
    <div class="container text-center">
        <p class="mb-0 small text-secondary">
            &copy; 2026 JTA Bank Systems. All Rights Reserved. Powered by Java EE & EJB.
        </p>
    </div>
</footer>

<!-- Bootstrap 5 Bundle JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>