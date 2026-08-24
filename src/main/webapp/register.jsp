<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JTA Bank | Register</title>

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

        /* Main Register Card */
        .register-card {
            background: #ffffff;
            width: 100%;
            max-width: 440px;
            border-radius: 24px;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.1);
            border: 1px solid #e2e8f0;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .register-card:hover {
            box-shadow: 0 30px 60px -10px rgba(15, 23, 42, 0.15);
        }

        /* Form Inputs */
        .input-group-text {
            background-color: #f8fafc;
            border-color: #cbd5e1;
            color: #64748b;
            border-top-left-radius: 12px;
            border-bottom-left-radius: 12px;
        }

        .form-control {
            border-color: #cbd5e1;
            border-top-right-radius: 12px;
            border-bottom-right-radius: 12px;
            padding: 12px 14px;
            font-size: 0.95rem;
            transition: all 0.25s ease-in-out;
        }

        .form-control:focus {
            border-color: var(--primary-blue);
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.12);
        }

        .form-control:focus + .input-group-text,
        .input-group:focus-within .input-group-text {
            border-color: var(--primary-blue);
            color: var(--primary-blue);
            background-color: #eff6ff;
        }

        /* Submit Button */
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

<!-- Header Logo -->
<header class="brand-header text-center animate__animated animate__fadeInDown">
    <a href="login.jsp" class="brand-logo d-inline-flex align-items-center gap-2">
        <i class="bi bi-bank text-primary fs-2"></i> JTA Bank
    </a>
</header>

<!-- Main Container -->
<main class="flex-grow-1 d-flex align-items-center justify-content-center p-3">
    <div class="register-card p-4 p-sm-5 animate__animated animate__fadeInUp">

        <div class="text-center mb-4">
            <span class="badge bg-primary-subtle text-primary px-3 py-2 rounded-pill fw-semibold mb-2">
                <i class="bi bi-person-plus me-1"></i> New Registration
            </span>
            <h1 class="h3 fw-bold text-dark mb-1">Create Account</h1>
            <p class="text-muted small">Join JTA Bank today for digital banking solutions</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
        <!-- Shake Animation for Error Alert -->
        <div class="alert custom-alert py-2.5 px-3 mb-4 text-center small animate__animated animate__shakeX d-flex align-items-center justify-content-center gap-2" role="alert">
            <i class="bi bi-exclamation-triangle-fill fs-6"></i>
            <div><%= request.getAttribute("error") %></div>
        </div>
        <% } %>

        <form action="register" method="post">

            <div class="mb-3">
                <label for="name" class="form-label fw-semibold text-secondary small">Full Name</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-person"></i></span>
                    <input type="text" id="name" name="name" class="form-control" placeholder="John Doe" required>
                </div>
            </div>

            <div class="mb-3">
                <label for="email" class="form-label fw-semibold text-secondary small">Email Address</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-envelope-at"></i></span>
                    <input type="email" id="email" name="email" class="form-control" placeholder="name@domain.com" required>
                </div>
            </div>

            <div class="mb-4">
                <label for="password" class="form-label fw-semibold text-secondary small">Password</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-lock"></i></span>
                    <input type="password" id="password" name="password" class="form-control" placeholder="••••••••" required>
                </div>
            </div>

            <button type="submit" class="btn btn-primary-action w-100 d-flex align-items-center justify-content-center gap-2">
                <i class="bi bi-check-circle-fill"></i> Register
            </button>

        </form>

        <div class="text-center mt-4 pt-3 border-top">
            <p class="text-muted small mb-0">
                Already have an account?
                <a href="login.jsp" class="text-primary fw-semibold text-decoration-none ms-1">Go To Login</a>
            </p>
        </div>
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