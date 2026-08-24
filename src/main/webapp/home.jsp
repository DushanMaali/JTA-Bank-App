<%@ page import="java.util.List" %>
<%@ page import="lk.dexter.ee.bank.entity.Account" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JTA Bank | Dashboard</title>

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

        /* Main Hero Section & Background */
        .main-hero-section {
            padding: 110px 0 70px 0;
            flex: 1;
            background: radial-gradient(circle at top right, rgba(37, 99, 235, 0.08), transparent 50%),
            radial-gradient(circle at bottom left, rgba(15, 23, 42, 0.05), transparent 50%);
        }

        /* Dashboard Cards */
        .account-card {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 10px 25px -5px rgba(15, 23, 42, 0.06);
            border: 1px solid #e2e8f0;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .account-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 35px -5px rgba(15, 23, 42, 0.12);
        }

        .badge-type {
            background-color: #e0e7ff;
            color: #3730a3;
            font-weight: 700;
            padding: 6px 14px;
            border-radius: 20px;
            letter-spacing: 0.3px;
            font-size: 0.75rem;
        }

        .btn-action {
            background: linear-gradient(135deg, #2563eb 0%, #1d4ed8 100%);
            color: #ffffff;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            box-shadow: 0 4px 14px rgba(37, 99, 235, 0.3);
            transition: all 0.3s ease;
        }

        .btn-action:hover {
            color: #ffffff;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.45);
        }

        .btn-action:active {
            transform: translateY(0);
        }

        .btn-outline-history {
            color: var(--primary-blue);
            border: 1.5px solid #bfdbfe;
            background-color: #eff6ff;
            transition: all 0.25s ease-in-out;
        }

        .btn-outline-history:hover {
            background-color: var(--primary-blue);
            color: #ffffff;
            border-color: var(--primary-blue);
            transform: translateY(-1px);
        }

        /* Footer */
        footer {
            background-color: var(--dark-navy);
            color: #94a3b8;
        }

        @media (max-width: 991px) {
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
                <li class="nav-item"><a class="nav-link active px-3" href="dashboard"><i class="bi bi-house-door me-1"></i>Home</a></li>
                <li class="nav-item"><a class="nav-link text-white-50 px-3" href="deposit"><i class="bi bi-arrow-down-circle me-1"></i>Deposit</a></li>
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
    <div class="container animate__animated animate__fadeInUp">

        <!-- Welcome Header Section -->
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-4 pb-4 border-bottom">
            <div>
                <span class="badge bg-primary-subtle text-primary px-3 py-2 rounded-pill fw-semibold mb-2">
                    <i class="bi bi-person-circle me-1"></i> Enterprise Banking Portal
                </span>
                <h1 class="h3 fw-bold text-dark mb-1">Welcome, ${sessionScope.userName}!</h1>
                <p class="text-muted small mb-0">Manage your bank accounts and financial operations easily.</p>
            </div>
            <div class="mt-3 mt-md-0">
                <a href="create-account" class="btn btn-action px-4 py-2.5 d-inline-flex align-items-center gap-2">
                    <i class="bi bi-plus-circle-fill"></i> Create New Account
                </a>
            </div>
        </div>

        <h2 class="h5 fw-bold text-secondary mb-4 d-flex align-items-center gap-2">
            <i class="bi bi-wallet2 text-primary"></i> Your Accounts
        </h2>

        <%
            List<Account> accounts = (List<Account>) request.getAttribute("accounts");

            if (accounts == null || accounts.isEmpty()) {
        %>
        <!-- Empty State Alert -->
        <div class="card p-5 text-center account-card border-0 animate__animated animate__fadeIn">
            <div class="card-body py-4">
                <div class="bg-primary-subtle text-primary p-3 rounded-circle d-inline-flex mb-3">
                    <i class="bi bi-wallet-2 fs-1"></i>
                </div>
                <h5 class="fw-bold text-dark mb-2">No Accounts Found</h5>
                <p class="text-muted small mb-4">You don't have an active bank account with us yet.</p>
                <a href="create-account" class="btn btn-action px-4 py-2.5 d-inline-flex align-items-center gap-2">
                    <i class="bi bi-plus-circle-fill"></i> Create New Account
                </a>
            </div>
        </div>
        <%
        } else {
        %>
        <!-- Accounts Grid -->
        <div class="row g-4">
            <% for (Account account: accounts) { %>
            <div class="col-md-6 col-lg-4">
                <div class="card account-card h-100 p-3">
                    <div class="card-body d-flex flex-column justify-content-between">
                        <div>
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <span class="badge-type uppercase"><%= account.getAccountType() %></span>
                                <span class="text-muted small font-monospace fw-semibold">
                                    <i class="bi bi-card-text me-1"></i><%= account.getAccNo() %>
                                </span>
                            </div>
                            <div class="mb-4">
                                <small class="text-muted d-block mb-1 font-monospace text-uppercase" style="letter-spacing: 0.5px; font-size: 0.75rem;">Current Balance</small>
                                <h3 class="fw-bold text-dark mb-0 font-monospace">LKR <%= account.getBalance() %></h3>
                            </div>
                        </div>

                        <div class="pt-3 border-top">
                            <a href="history?accountNo=<%= account.getAccNo() %>" class="btn btn-outline-history btn-sm w-100 fw-semibold rounded-3 py-2 d-flex align-items-center justify-content-center gap-2">
                                <i class="bi bi-clock-history"></i> View Transaction History
                            </a>
                        </div>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
        <%
            }
        %>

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