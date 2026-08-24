<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JTA Bank | Transaction History</title>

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

        /* Main Section & Background */
        .main-hero-section {
            padding: 110px 0 70px 0;
            flex: 1;
            background: radial-gradient(circle at top right, rgba(37, 99, 235, 0.08), transparent 50%),
            radial-gradient(circle at bottom left, rgba(15, 23, 42, 0.05), transparent 50%);
        }

        /* Card Styling */
        .history-card {
            background: #ffffff;
            border-radius: 24px;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.1);
            border: 1px solid #e2e8f0;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .history-card:hover {
            box-shadow: 0 30px 60px -10px rgba(15, 23, 42, 0.15);
        }

        .table > :not(caption) > * > * {
            padding: 1.1rem 1.25rem;
            vertical-align: middle;
        }

        .table-light {
            background-color: #f8fafc;
        }

        /* Custom Badges */
        .badge-deposit {
            background-color: #dcfce7;
            color: #15803d;
            border: 1px solid #bbf7d0;
            font-weight: 600;
            font-size: 0.75rem;
        }

        .badge-withdraw {
            background-color: #fee2e2;
            color: #b91c1c;
            border: 1px solid #fecaca;
            font-weight: 600;
            font-size: 0.75rem;
        }

        .badge-transfer {
            background-color: #e0e7ff;
            color: #4338ca;
            border: 1px solid #c7d2fe;
            font-weight: 600;
            font-size: 0.75rem;
        }

        /* Action Buttons */
        .btn-back {
            background-color: #ffffff;
            color: #475569;
            border: 1.5px solid #cbd5e1;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.25s ease-in-out;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.04);
        }

        .btn-back:hover {
            background-color: #f1f5f9;
            color: #0f172a;
            border-color: #94a3b8;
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
                <li class="nav-item"><a class="nav-link text-white-50 px-3" href="dashboard"><i class="bi bi-house-door me-1"></i>Home</a></li>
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

        <!-- Top Header & Action Row -->
        <div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-3 mb-4">
            <div>
                <span class="badge bg-primary-subtle text-primary px-3 py-2 rounded-pill fw-semibold mb-2">
                    <i class="bi bi-clock-history me-1"></i> Account Activity Audit
                </span>
                <h1 class="h3 fw-bold text-dark mb-1">Transaction History</h1>
                <p class="text-muted small mb-0">
                    Showing records for Account No:
                    <span class="fw-bold text-primary font-monospace fs-6">${requestScope.accountNo}</span>
                </p>
            </div>
            <div>
                <a href="dashboard" class="btn btn-back px-3 py-2 small d-inline-flex align-items-center gap-2">
                    <i class="bi bi-arrow-left"></i> Back to Dashboard
                </a>
            </div>
        </div>

        <!-- History Card with Table -->
        <div class="history-card overflow-hidden">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-light border-bottom">
                    <tr>
                        <th scope="col" class="text-secondary small fw-bold px-4">DATE / TIME</th>
                        <th scope="col" class="text-secondary small fw-bold">TYPE</th>
                        <th scope="col" class="text-secondary small fw-bold">AMOUNT</th>
                        <th scope="col" class="text-secondary small fw-bold">RELATED ACCOUNT</th>
                        <th scope="col" class="text-secondary small fw-bold text-end px-4">BALANCE AFTER</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty requestScope.transactions}">
                            <c:forEach var="transaction" items="${requestScope.transactions}">
                                <tr>
                                    <td class="small text-muted px-4 font-monospace">
                                        <i class="bi bi-calendar-event me-1 text-secondary opacity-75"></i>
                                            ${transaction.timestamp}
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${transaction.transactionType == 'DEPOSIT' || transaction.transactionType == 'CREDITED'}">
                                                <span class="badge badge-deposit px-3 py-1.5 rounded-pill d-inline-flex align-items-center gap-1">
                                                    <i class="bi bi-arrow-down-left-circle-fill"></i> ${transaction.transactionType}
                                                </span>
                                            </c:when>
                                            <c:when test="${transaction.transactionType == 'WITHDRAW' || transaction.transactionType == 'DEBITED'}">
                                                <span class="badge badge-withdraw px-3 py-1.5 rounded-pill d-inline-flex align-items-center gap-1">
                                                    <i class="bi bi-arrow-up-right-circle-fill"></i> ${transaction.transactionType}
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-transfer px-3 py-1.5 rounded-pill d-inline-flex align-items-center gap-1">
                                                    <i class="bi bi-arrow-left-right"></i> ${transaction.transactionType}
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="fw-bold text-dark font-monospace">
                                        LKR <fmt:formatNumber value="${transaction.amount}" type="number" minFractionDigits="2" maxFractionDigits="2" groupingUsed="true"/>
                                    </td>
                                    <td class="text-muted font-monospace small">
                                        <c:out value="${transaction.relatedAccountNo}" default="N/A"/>
                                    </td>
                                    <td class="fw-bold text-end text-dark font-monospace px-4">
                                        LKR <fmt:formatNumber value="${transaction.balanceAfter}" type="number" minFractionDigits="2" maxFractionDigits="2" groupingUsed="true"/>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="5" class="text-center py-5 text-muted">
                                    <div class="py-4">
                                        <i class="bi bi-receipt text-secondary opacity-50 fs-1 d-block mb-2"></i>
                                        <p class="mb-0 fw-medium">No transaction history found for this account.</p>
                                    </div>
                                </td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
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