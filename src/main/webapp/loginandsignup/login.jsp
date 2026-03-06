<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Ocean View Resort</title>

    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <!-- Google Font: Poppins -->
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            /* Tropical beach background */
            background: url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=2073&auto=format&fit=crop') 
                        no-repeat center center / cover;
            position: relative;
        }

        /* Subtle overlay + blur for better readability */
        body::before {
            content: '';
            position: absolute;
            inset: 0;
            background: rgba(0, 0, 0, 0.12);
            backdrop-filter: blur(5px);
            -webkit-backdrop-filter: blur(5px);
            z-index: -1;
        }

        .login-card {
            width: 100%;
            max-width: 440px;
            background: rgba(255, 255, 255, 0.78);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.55);
            border-radius: 24px;
            padding: 50px 42px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.12);
            text-align: center;
            margin: 20px;
        }

        .logo-icon {
            font-size: 48px;
            color: #2563eb; /* ocean blue */
            margin-bottom: 12px;
        }

        h2 {
            color: #0f172a;
            font-size: 26px;
            font-weight: 700;
            margin-bottom: 6px;
        }

        .subtitle {
            color: #2563eb;
            font-size: 12px;
            letter-spacing: 1.8px;
            text-transform: uppercase;
            font-weight: 600;
            margin-bottom: 40px;
        }

        .input-group {
            margin-bottom: 24px;
            text-align: left;
        }

        .input-label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 8px;
            margin-left: 4px;
        }

        .input-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-wrapper i {
            position: absolute;
            left: 16px;
            color: #64748b;
            font-size: 16px;
            pointer-events: none;
        }

        .form-control {
            width: 100%;
            padding: 15px 15px 15px 48px;
            border: none;
            background: rgba(255, 255, 255, 0.65);
            border-radius: 14px;
            font-size: 15px;
            color: #1e293b;
            transition: all 0.25s ease;
        }

        .form-control:focus {
            background: white;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.22);
            outline: none;
        }

        .form-control::placeholder {
            color: #94a3b8;
        }

        .options-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 13px;
            color: #475569;
            margin-bottom: 32px;
            flex-wrap: wrap;
            gap: 12px;
        }

        .forgot-link {
            color: #2563eb;
            text-decoration: none;
            font-weight: 500;
        }

        .forgot-link:hover {
            text-decoration: underline;
        }

        .btn-login {
            width: 100%;
            padding: 16px;
            background: #1d4ed8;
            color: white;
            border: none;
            border-radius: 14px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
        }

        .btn-login:hover {
            background: #1e40af;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(29, 78, 216, 0.3);
        }

        .footer-note {
            margin-top: 36px;
            font-size: 11px;
            color: #64748b;
        }

        .footer-links {
            position: absolute;
            bottom: 24px;
            left: 0;
            right: 0;
            text-align: center;
            font-size: 12px;
            color: white;
            text-shadow: 0 1px 3px rgba(0,0,0,0.5);
        }

        .footer-links a {
            color: white;
            text-decoration: none;
            margin: 0 14px;
            transition: color 0.2s;
        }

        .footer-links a:hover {
            color: #dbeafe;
        }

        @media (max-width: 480px) {
            .login-card {
                padding: 40px 24px;
                border-radius: 20px;
            }
            .btn-login {
                padding: 14px;
                font-size: 15px;
            }
        }
    </style>
</head>
<body>

    <div class="login-card">
        <div class="logo-icon">
            <i class="fa-solid fa-water"></i>
        </div>
        <h2>Ocean View Resort</h2>
        <p class="subtitle">Property Management System</p>

        <form action="${pageContext.request.contextPath}/LoginServlet" method="post">

            <% if (request.getAttribute("errorMessage") != null) { %>
                <div style="color: #ef4444; font-size: 14px; margin-bottom: 20px; background: rgba(239, 68, 68, 0.1); padding: 10px; border-radius: 8px; text-align: center;">
                    <i class="fa-solid fa-circle-exclamation"></i> <%= request.getAttribute("errorMessage") %>
                </div>
            <% } %>

            <div class="input-group">
                <label class="input-label">Username</label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-user"></i>
                    <input type="text" name="username" class="form-control" placeholder="Enter your username" required>
                </div>
            </div>

            <div class="input-group">
                <label class="input-label">Password</label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-lock"></i>
                    <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                </div>
            </div>

     

            <button type="submit" class="btn-login">
                Access Dashboard <i class="fa-solid fa-arrow-right"></i>
            </button>
        </form>

        <div class="footer-note">
            Ocean View Resort © 2026<br>
            Secured Property Management Access
        </div>
    </div>

    <div class="footer-links">
        <a href="#">Help Center</a> •
        <a href="#">Privacy Policy</a> •
        <a href="#">Contact Support</a>
    </div>

</body>
</html>