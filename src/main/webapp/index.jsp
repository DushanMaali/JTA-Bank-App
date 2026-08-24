<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JTA Bank | Next-Gen Digital Banking</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <!-- Google Fonts: Inter -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Animate.css -->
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

        .btn-nav-outline {
            border: 1.5px solid rgba(255, 255, 255, 0.25);
            color: #ffffff !important;
            border-radius: 8px;
            padding: 8px 22px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn-nav-outline:hover {
            background-color: rgba(255, 255, 255, 0.15);
            border-color: #ffffff;
            transform: translateY(-2px);
        }

        .btn-nav-primary {
            background: linear-gradient(135deg, #2563eb 0%, #1d4ed8 100%);
            color: #ffffff !important;
            border-radius: 8px;
            padding: 8px 24px;
            font-weight: 600;
            box-shadow: 0 4px 14px rgba(37, 99, 235, 0.4);
            transition: all 0.3s ease;
        }

        .btn-nav-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(37, 99, 235, 0.6);
        }

        /* Hero Section */
        .hero-section {
            padding: 90px 0 70px 0;
            background: radial-gradient(circle at top right, rgba(37, 99, 235, 0.1), transparent 50%),
            radial-gradient(circle at bottom left, rgba(15, 23, 42, 0.05), transparent 50%);
        }

        .hero-title {
            font-size: 3.2rem;
            font-weight: 800;
            line-height: 1.2;
            color: var(--dark-navy);
            letter-spacing: -1px;
        }

        .hero-title span {
            background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero-img-container {
            position: relative;
        }

        .hero-img {
            border-radius: 24px;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.25);
            transition: transform 0.5s ease;
            width: 100%;
            object-fit: cover;
        }

        /* Floating Badges */
        .floating-card {
            position: absolute;
            background: rgba(255, 255, 255, 0.92);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.7);
            border-radius: 16px;
            padding: 14px 20px;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
            animation: float 4s ease-in-out infinite;
        }

        .floating-card-1 {
            top: 8%;
            left: -25px;
        }

        .floating-card-2 {
            bottom: 8%;
            right: -20px;
            animation-delay: 2s;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
        }

        /* Feature Cards */
        .feature-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 32px 24px;
            border: 1px solid #e2e8f0;
            transition: all 0.3s ease;
            height: 100%;
        }

        .feature-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.08);
            border-color: #cbd5e1;
        }

        .icon-box {
            width: 54px;
            height: 54px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin-bottom: 20px;
        }

        /* Footer */
        footer {
            background-color: var(--dark-navy);
            color: #94a3b8;
        }

        @media (max-width: 991px) {
            .hero-title { font-size: 2.4rem; }
            .floating-card { display: none; }
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top shadow-sm animate__animated animate__fadeInDown">
    <div class="container">
        <a class="navbar-brand text-white d-flex align-items-center gap-2" href="index.jsp">
            <i class="bi bi-bank text-primary fs-3"></i> JTA Bank
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-lg-center gap-2 mt-3 mt-lg-0">
                <li class="nav-item">
                    <a class="btn btn-nav-outline me-lg-2 w-100" href="login.jsp">
                        <i class="bi bi-box-arrow-in-right me-1"></i> Login
                    </a>
                </li>
                <li class="nav-item">
                    <a class="btn btn-nav-primary w-100" href="register.jsp">
                        <i class="bi bi-person-plus me-1"></i> Register
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<section class="hero-section">
    <div class="container">
        <div class="row align-items-center gy-5">
            <!-- Left Column: Content -->
            <div class="col-lg-6 animate__animated animate__fadeInLeft">
                <span class="badge bg-primary-subtle text-primary px-3 py-2 rounded-pill fw-semibold mb-3">
                    <i class="bi bi-shield-check me-1"></i> Next-Gen Secure Banking
                </span>
                <h1 class="hero-title mb-4">
                    Smart Digital Banking for <span>Your Financial Future</span>
                </h1>
                <p class="lead text-secondary mb-4">
                    Manage your accounts, perform instant transfers in LKR, and track transactions seamlessly with JTA Bank's modern Enterprise Banking Portal.
                </p>
                <div class="d-flex flex-sm-row flex-column gap-3">
                    <a href="register.jsp" class="btn btn-primary btn-lg px-4 py-3 fw-semibold shadow-sm rounded-3">
                        Open an Account <i class="bi bi-arrow-right ms-2"></i>
                    </a>
                    <a href="login.jsp" class="btn btn-outline-secondary btn-lg px-4 py-3 fw-semibold rounded-3">
                        Access Portal
                    </a>
                </div>
            </div>

            <!-- Right Column: Visual Showcase -->
            <div class="col-lg-6 animate__animated animate__fadeInRight">
                <div class="hero-img-container position-relative">
                    <img src="https://images.unsplash.com/photo-1563986768609-322da13575f3?auto=format&fit=crop&w=1200&q=80"
                         alt="Banking Dashboard Preview"
                         class="hero-img">

                    <!-- Floating Badge 1 -->
                    <div class="floating-card floating-card-1 d-flex align-items-center gap-3">
                        <div class="bg-success-subtle text-success p-2 rounded-circle">
                            <i class="bi bi-check-circle-fill fs-4"></i>
                        </div>
                        <div>
                            <div class="fw-bold text-dark small">Instant Transfer</div>
                            <div class="text-muted extra-small">Fast & Reliable (LKR)</div>
                        </div>
                    </div>

                    <!-- Floating Badge 2 -->
                    <div class="floating-card floating-card-2 d-flex align-items-center gap-3">
                        <div class="bg-primary-subtle text-primary p-2 rounded-circle">
                            <i class="bi bi-shield-lock-fill fs-4"></i>
                        </div>
                        <div>
                            <div class="fw-bold text-dark small">256-Bit Security</div>
                            <div class="text-muted extra-small">Enterprise Grade</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Features Grid Section -->
<section class="py-5 bg-white">
    <div class="container py-4">
        <div class="text-center mb-5 animate__animated animate__fadeIn">
            <h2 class="fw-bold text-dark mb-2">Why Choose JTA Bank?</h2>
            <p class="text-muted">Built with Java Enterprise Edition for ultimate performance and security.</p>
        </div>

        <div class="row g-4">
            <!-- Feature 1 -->
            <div class="col-md-4 animate__animated animate__fadeInUp">
                <div class="feature-card">
                    <div class="icon-box bg-primary-subtle text-primary">
                        <i class="bi bi-lightning-charge-fill"></i>
                    </div>
                    <h5 class="fw-bold text-dark mb-2">Real-Time Transactions</h5>
                    <p class="text-muted small mb-0">Deposit, withdraw, and transfer funds instantly across accounts with total accuracy.</p>
                </div>
            </div>

            <!-- Feature 2 -->
            <div class="col-md-4 animate__animated animate__fadeInUp" style="animation-delay: 0.2s;">
                <div class="feature-card">
                    <div class="icon-box bg-success-subtle text-success">
                        <i class="bi bi-wallet-fill"></i>
                    </div>
                    <h5 class="fw-bold text-dark mb-2">Multiple Account Types</h5>
                    <p class="text-muted small mb-0">Flexibility to open Savings, Checking, or Business accounts tailored to your needs.</p>
                </div>
            </div>

            <!-- Feature 3 -->
            <div class="col-md-4 animate__animated animate__fadeInUp" style="animation-delay: 0.4s;">
                <div class="feature-card">
                    <div class="icon-box bg-warning-subtle text-warning">
                        <i class="bi bi-shield-shaded"></i>
                    </div>
                    <h5 class="fw-bold text-dark mb-2">EJB Security</h5>
                    <p class="text-muted small mb-0">Transactions managed securely using Enterprise JavaBeans & JTA Architecture.</p>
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

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>