<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page import="java.util.List" %>
<%@ page import="lk.dexter.ee.bank.entity.Account" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JTA Bank | Deposit</title>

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
            --emerald-green: #059669;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--slate-bg);
            color: #334155;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            overflow-x: hidden;
        }

        /* Navigation Bar */
        .navbar {
            background-color: rgba(15, 23, 42, 0.95) !important;
            backdrop-filter: blur(12px);
        }

        .navbar-brand {
            font-weight: 800;
            font-size: 1.5rem;
            letter-spacing: -0.5px;
        }

        .nav-link {
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .nav-link.active {
            color: #60a5fa !important;
            font-weight: 600;
        }

        /* Main Section & Background */
        .main-hero-section {
            padding: 110px 0 70px 0;
            flex: 1;
            background: radial-gradient(circle at top right, rgba(37, 99, 235, 0.1), transparent 50%),
            radial-gradient(circle at bottom left, rgba(16, 185, 129, 0.08), transparent 50%);
        }

        /* Form Card Styling */
        .deposit-card {
            background: #ffffff;
            border-radius: 24px;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.12);
            border: 1px solid #e2e8f0;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .deposit-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 30px 60px -10px rgba(15, 23, 42, 0.18);
        }

        .form-control, .form-select {
            border-radius: 10px;
            padding: 12px 16px;
            border: 1.5px solid #e2e8f0;
            font-weight: 500;
            transition: all 0.25s ease-in-out;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--primary-blue);
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15);
        }

        .input-group-text {
            border-radius: 10px 0 0 10px;
            background-color: #f1f5f9;
            border: 1.5px solid #e2e8f0;
            border-right: none;
            color: #475569;
            font-weight: 700;
        }

        .input-group .form-control {
            border-radius: 0 10px 10px 0;
        }

        .btn-action {
            background: linear-gradient(135deg, #2563eb 0%, #1d4ed8 100%);
            color: #ffffff;
            border: none;
            border-radius: 10px;
            padding: 14px;
            font-weight: 600;
            font-size: 1rem;
            box-shadow: 0 4px 14px rgba(37, 99, 235, 0.35);
            transition: all 0.3s ease;
        }

        .btn-action:hover {
            color: #ffffff;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.5);
        }

        .btn-action:active {
            transform: translateY(0);
        }

        /* Visual Media Showcase & Floating Badges */
        .hero-img-container {
            position: relative;
        }

        .hero-img {
            border-radius: 24px;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.25);
            width: 100%;
            height: 480px;
            object-fit: cover;
        }

        .floating-card {
            position: absolute;
            background: rgba(255, 255, 255, 0.92);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.8);
            border-radius: 16px;
            padding: 14px 20px;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
            animation: float 4s ease-in-out infinite;
        }

        .floating-card-1 {
            top: 10%;
            left: -20px;
        }

        .floating-card-2 {
            bottom: 10%;
            right: -20px;
            animation-delay: 2s;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
        }

        /* Footer */
        footer {
            background-color: var(--dark-navy);
            color: #94a3b8;
        }

        @media (max-width: 991px) {
            .floating-card { display: none; }
            .main-hero-section { padding-top: 90px; }
        }
    </style>
</head>
<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top shadow-sm animate__animated animate__fadeInDown">
    <div class="container">
        <a class="navbar-brand text-white d-flex align-items-center gap-2" href="dashboard">
            <i class="bi bi-bank text-primary fs-3"></i> JTA Bank
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-lg-center gap-2 mt-3 mt-lg-0">
                <li class="nav-item"><a class="nav-link text-white-50 px-3" href="dashboard"><i class="bi bi-house-door me-1"></i>Home</a></li>
                <li class="nav-item"><a class="nav-link active px-3" href="deposit"><i class="bi bi-arrow-down-circle me-1"></i>Deposit</a></li>
                <li class="nav-item"><a class="nav-link text-white-50 px-3" href="withdraw"><i class="bi bi-arrow-up-circle me-1"></i>Withdraw</a></li>
                <li class="nav-item"><a class="nav-link text-white-50 px-3" href="transferConfirmed"><i class="bi bi-arrow-left-right me-1"></i>Transfer</a></li>
                <li class="nav-item"><a class="nav-link text-white-50 px-3" href="create-account"><i class="bi bi-plus-circle me-1"></i>Create Account</a></li>
                <li class="nav-item ms-lg-2">
                    <a class="btn btn-outline-danger btn-sm px-3 rounded-3 fw-semibold" href="logout">
                        <i class="bi bi-box-arrow-right me-1"></i> Logout
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Main Container -->
<section class="main-hero-section d-flex align-items-center">
    <div class="container">
        <div class="row align-items-center gy-5">

            <!-- Left Column: Deposit Form Card -->
            <div class="col-lg-6 animate__animated animate__fadeInLeft">
                <div class="deposit-card p-4 p-sm-5 ms-auto me-auto">

                    <div class="text-center mb-4">
                        <span class="badge bg-success-subtle text-success px-3 py-2 rounded-pill fw-semibold mb-3">
                            <i class="bi bi-shield-check me-1"></i> Instant Credit System
                        </span>
                        <h1 class="h3 fw-bold text-dark mb-1">Deposit Money</h1>
                        <p class="text-muted small mb-0">Select an active account and enter your deposit amount</p>
                    </div>

                    <% if (request.getAttribute("error") != null) { %>
                    <!-- Dynamic Error Alert -->
                    <div class="alert alert-danger py-2 px-3 mb-4 text-center small animate__animated animate__shakeX" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-1"></i> <%= request.getAttribute("error") %>
                    </div>
                    <% } %>

                    <form action="deposit" method="post">

                        <!-- Account Selection -->
                        <div class="mb-3">
                            <label for="accountNo" class="form-label fw-semibold text-secondary small">
                                <i class="bi bi-credit-card-2-front me-1 text-primary"></i> Account No
                            </label>
                            <select id="accountNo" name="accountNo" class="form-select" required>
                                <option value="" disabled selected>Select Account</option>
                                <c:forEach var="account" items="${requestScope.accounts}">
                                    <option value="${account.accNo}">${account.accNo}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <!-- Deposit Amount -->
                        <div class="mb-4">
                            <label for="amount" class="form-label fw-semibold text-secondary small">
                                <i class="bi bi-cash-coin me-1 text-success"></i> Deposit Amount
                            </label>
                            <div class="input-group">
                                <span class="input-group-text">LKR</span>
                                <input type="number"
                                       step="0.01"
                                       min="0.01"
                                       id="amount"
                                       name="amount"
                                       class="form-control"
                                       placeholder="0.00"
                                       required>
                            </div>
                        </div>

                        <!-- Submit Button -->
                        <button type="submit" class="btn btn-action w-100 d-flex align-items-center justify-content-center gap-2">
                            <i class="bi bi-arrow-down-circle-fill"></i> Deposit
                        </button>

                    </form>

                </div>
            </div>

            <!-- Right Column: Visual Media Showcase & Floating Badges -->
            <div class="col-lg-6 animate__animated animate__fadeInRight">
                <div class="hero-img-container">
                    <img src="https://images.unsplash.com/photo-1554224155-8d04cb21cd6c?auto=format&fit=crop&w=1200&q=80"
                         alt="Digital Deposit Showcase"
                         class="hero-img">

                    <!-- Floating Badge 1 -->
                    <div class="floating-card floating-card-1 d-flex align-items-center gap-3">
                        <div class="bg-success-subtle text-success p-2 rounded-circle">
                            <i class="bi bi-lightning-charge-fill fs-4"></i>
                        </div>
                        <div>
                            <div class="fw-bold text-dark small">Instant Credit</div>
                            <div class="text-muted extra-small">Real-Time Balance Update</div>
                        </div>
                    </div>

                    <!-- Floating Badge 2 -->
                    <div class="floating-card floating-card-2 d-flex align-items-center gap-3">
                        <div class="bg-primary-subtle text-primary p-2 rounded-circle">
                            <i class="bi bi-shield-lock-fill fs-4"></i>
                        </div>
                        <div>
                            <div class="fw-bold text-dark small">Encrypted Transaction</div>
                            <div class="text-muted extra-small">End-to-End Enterprise Protection</div>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>
</section>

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