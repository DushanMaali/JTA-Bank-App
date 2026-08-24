<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JTA Bank | Confirm Transfer</title>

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

        /* Top Bar Branding */
        .brand-header {
            padding: 2rem 0 1rem 0;
        }

        .brand-logo {
            font-weight: 800;
            font-size: 1.75rem;
            letter-spacing: -0.5px;
            color: var(--dark-navy);
            text-decoration: none;
        }

        /* Main Confirmation Card */
        .confirm-card {
            background: #ffffff;
            width: 100%;
            max-width: 480px;
            border-radius: 24px;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.1);
            border: 1px solid #e2e8f0;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .confirm-card:hover {
            box-shadow: 0 30px 60px -10px rgba(15, 23, 42, 0.15);
        }

        /* Transfer Summary Details Box */
        .summary-box {
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
        }

        .detail-row {
            padding: 10px 0;
            border-bottom: 1px dashed #e2e8f0;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        /* Buttons */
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

        .btn-secondary-action {
            border-radius: 12px;
            padding: 12px;
            font-weight: 600;
            border-color: #cbd5e1;
            color: #64748b;
            transition: all 0.25s ease;
        }

        .btn-secondary-action:hover {
            background-color: #f1f5f9;
            color: var(--dark-navy);
            border-color: #94a3b8;
        }

        /* Footer */
        footer {
            background-color: var(--dark-navy);
            color: #94a3b8;
        }
    </style>
</head>
<body>

<!-- Header Logo -->
<header class="brand-header text-center animate__animated animate__fadeInDown">
    <a href="login.jsp" class="brand-logo d-inline-flex align-items-center gap-2">
        <i class="bi bi-bank text-primary fs-2"></i> JTA Bank
    </a>
</header>

<!-- Main Container -->
<main class="flex-grow-1 d-flex align-items-center justify-content-center p-3">
    <div class="confirm-card p-4 p-sm-5 animate__animated animate__fadeInUp">

        <div class="text-center mb-4">
            <span class="badge bg-primary-subtle text-primary px-3 py-2 rounded-pill fw-semibold mb-3">
                <i class="bi bi-shield-check me-1 fs-6"></i> Transfer Verification
            </span>
            <h1 class="h3 fw-bold text-dark mb-1">Confirm Transfer</h1>
            <p class="text-muted small">Please verify details before executing the transaction</p>
        </div>

        <!-- Details Summary Box -->
        <div class="summary-box p-3 p-sm-4 mb-4">
            <div class="d-flex justify-content-between align-items-center detail-row">
                <span class="text-secondary small fw-medium">From Account</span>
                <span class="fw-semibold text-dark font-monospace">${requestScope.sourceAccountNo}</span>
            </div>

            <div class="d-flex justify-content-between align-items-center detail-row">
                <span class="text-secondary small fw-medium">To Account</span>
                <span class="fw-semibold text-dark font-monospace">${requestScope.destinationAccountNo}</span>
            </div>

            <div class="d-flex justify-content-between align-items-center detail-row">
                <span class="text-secondary small fw-medium">Recipient Name</span>
                <span class="fw-bold text-success">${requestScope.destinationAccountName}</span>
            </div>

            <div class="pt-3 mt-1 d-flex justify-content-between align-items-center">
                <span class="text-secondary small fw-semibold">Transfer Amount</span>
                <span class="fs-3 fw-bold text-primary">
                    LKR<fmt:formatNumber value="${requestScope.amount}" pattern="#,##0.00"/>
                </span>
            </div>
        </div>

        <!-- Form submitting back to /transfer doPost -->
        <form action="transfer" method="post">
            <input type="hidden" name="sourceAccountNo" value="${requestScope.sourceAccountNo}">
            <input type="hidden" name="destinationAccountNo" value="${requestScope.destinationAccountNo}">
            <input type="hidden" name="amount" value="${requestScope.amount}">

            <div class="d-grid gap-2">
                <button type="submit" class="btn btn-primary-action d-flex align-items-center justify-content-center gap-2">
                    <i class="bi bi-check-circle-fill"></i> Confirm & Execute
                </button>
                <a href="transfer" class="btn btn-secondary-action text-decoration-none text-center">
                    Cancel Transfer
                </a>
            </div>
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