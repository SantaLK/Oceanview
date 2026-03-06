<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="models.User" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Settings - Ocean View Resort</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #4318FF;
            --primary-hover: #3311CC;
            --bg-body: #F4F7FE;
            --text-main: #2B3674;
            --text-muted: #A3AED0;
            --white: #FFFFFF;
            --glass: rgba(255, 255, 255, 0.7);
            --shadow: 0px 10px 30px rgba(0, 0, 0, 0.05);
            --border-radius: 20px;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Plus Jakarta Sans', sans-serif;
        }

        body {
            background: var(--bg-body);
            color: var(--text-main);
            min-height: 100vh;
            display: flex;
        }

        .sidebar {
            width: 290px;
            background: var(--white);
            padding: 40px 20px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
        }

        .brand {
            font-size: 26px;
            font-weight: 800;
            color: var(--text-main);
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 50px;
            padding-left: 15px;
        }

        .nav-links {
            list-style: none;
        }

        .nav-item {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 15px 20px;
            color: var(--text-muted);
            text-decoration: none;
            font-weight: 600;
            transition: 0.3s;
            border-radius: 12px;
            margin-bottom: 5px;
        }

        .nav-item:hover,
        .nav-item.active {
            color: var(--primary);
            background: #F4F7FE;
        }

        .main-content {
            margin-left: 290px;
            flex: 1;
            padding: 40px;
        }

        .header {
            margin-bottom: 40px;
        }

        .header h1 {
            font-size: 34px;
            font-weight: 800;
        }

        .header p {
            color: var(--text-muted);
            margin-top: 5px;
        }

        .settings-grid {
            display: grid;
            grid-template-columns: 1fr 1.5fr;
            gap: 30px;
        }

        .card {
            background: var(--white);
            border-radius: var(--border-radius);
            padding: 30px;
            box-shadow: var(--shadow);
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .profile-card {
            text-align: center;
        }

        .avatar-container {
            position: relative;
            width: 120px;
            height: 120px;
            margin: 0 auto 20px;
        }

        .avatar {
            width: 100%;
            height: 100%;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid var(--white);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }

        .profile-card h3 {
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .profile-card p.role-text {
            color: var(--text-muted);
            font-size: 14px;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 20px;
            text-align: left;
        }

        .form-group label {
            display: block;
            font-size: 14px;
            font-weight: 700;
            margin-bottom: 8px;
            color: var(--text-main);
        }

        .form-control {
            width: 100%;
            padding: 14px 16px;
            border-radius: 12px;
            border: 1px solid #E0E5F2;
            outline: none;
            transition: 0.3s;
        }

        .form-control:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(67, 24, 255, 0.1);
        }

        .btn {
            padding: 12px 24px;
            border-radius: 12px;
            border: none;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .btn-primary {
            background: var(--primary);
            color: white;
            width: 100%;
        }

        .btn-logout {
            background: #FFF5F5;
            color: #EE5D50;
            margin-top: 20px;
            width: 100%;
            text-decoration: none;
        }

        .alert {
            padding: 15px;
            border-radius: 12px;
            margin-bottom: 20px;
            font-size: 14px;
            font-weight: 600;
        }

        .alert-success { background: #E6FAF5; color: #05CD99; }
        .alert-error { background: #FFF5F5; color: #EE5D50; }

        .info-item {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #F4F7FE;
        }

        .info-item:last-child { border-bottom: none; }
        .info-label { color: var(--text-muted); font-size: 14px; }
        .info-value { font-weight: 600; font-size: 14px; }
    </style>
</head>

<body>
    <% 
        User user = (User) request.getAttribute("user"); 
        String fullName = (user != null && user.getFullName() != null) ? user.getFullName() : "User"; 
        String username = (user != null) ? user.getUsername() : ""; 
        String role = (user != null && user.getRole() != null) ? user.getRole() : "Staff"; 
        
        // Prepare Avatar URL to prevent long strings in HTML
        String avatarNameParam = fullName.replace(" ", "+");
        String avatarUrl = "https://ui-avatars.com/api/?name=" + avatarNameParam + "&background=4318FF&color=fff&size=128";
    %>

    <div class="sidebar">
        <div>
            <div class="brand">
                <i class="fa-solid fa-hotel brand-icon"></i> Ocean View
            </div>
            <ul class="nav-links">
                <li><a href="<%= request.getContextPath() %>/DashboardServlet" class="nav-item">
                    <i class="fa-solid fa-border-all"></i> Dashboard</a></li>
                <li><a href="<%= request.getContextPath() %>/MainPages/add_reservation.jsp" class="nav-item">
                    <i class="fa-solid fa-plus-circle"></i> New Reservation</a></li>
                <li><a href="<%= request.getContextPath() %>/GuestServlet" class="nav-item">
                    <i class="fa-solid fa-users"></i> Guest Records</a></li>
                <li><a href="<%= request.getContextPath() %>/BillingServlet" class="nav-item">
                    <i class="fa-solid fa-file-invoice-dollar"></i> Billing</a></li>
                <li><a href="<%= request.getContextPath() %>/ReportServlet" class="nav-item">
                    <i class="fa-solid fa-chart-pie"></i> Reports</a></li>
            </ul>
        </div>
        <ul class="nav-links">
            <li><a href="<%= request.getContextPath() %>/user_manual.jsp" class="nav-item">
                <i class="fa-regular fa-circle-question"></i> Help Center</a></li>
            <li><a href="<%= request.getContextPath() %>/UserServlet?action=settings" class="nav-item active">
                <i class="fa-solid fa-gear"></i> Settings</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="header">
            <h1>Account Settings</h1>
            <p>Manage your profile and account preferences</p>
        </div>

        <% if (request.getAttribute("successMessage") != null) { %>
            <div class="alert alert-success">
                <i class="fa-solid fa-circle-check"></i> <%= request.getAttribute("successMessage") %>
            </div>
        <% } %>

        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert alert-error">
                <i class="fa-solid fa-circle-exclamation"></i> <%= request.getAttribute("errorMessage") %>
            </div>
        <% } %>

        <div class="settings-grid">
            <div class="card profile-card">
                <div class="avatar-container">
                    <img src="<%= avatarUrl %>" alt="Avatar" class="avatar">
                </div>
                <h3><%= fullName %></h3>
                <p class="role-text"><%= role %></p>

                <div class="info-item">
                    <span class="info-label">Username</span>
                    <span class="info-value">@<%= username %></span>
                </div>
                <div class="info-item">
                    <span class="info-label">Account Status</span>
                    <span class="info-value" style="color: #05CD99;">Active</span>
                </div>

                <form action="<%= request.getContextPath() %>/UserServlet" method="post">
                    <input type="hidden" name="action" value="logout">
                    <button type="submit" class="btn btn-logout">
                        <i class="fa-solid fa-right-from-bracket"></i> Sign Out
                    </button>
                </form>
            </div>

            <div class="card">
                <h3 style="margin-bottom: 25px;">Basic Information</h3>
                <form action="<%= request.getContextPath() %>/UserServlet" method="post">
                    <input type="hidden" name="action" value="updateProfile">

                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" name="fullName" class="form-control" value="<%= fullName %>" placeholder="Enter your full name">
                    </div>

                    <div class="form-group">
                        <label>Username (Cannot be changed)</label>
                        <input type="text" class="form-control" value="<%= username %>" readonly style="background: #F4F7FE; cursor: not-allowed;">
                    </div>

                    <div class="form-group">
                        <label>Role</label>
                        <input type="text" class="form-control" value="<%= role %>" readonly style="background: #F4F7FE; cursor: not-allowed;">
                    </div>

                    <button type="submit" class="btn btn-primary">
                        <i class="fa-solid fa-save"></i> Save Changes
                    </button>
                </form>

                <div style="margin-top: 40px; padding-top: 20px; border-top: 1px solid #F4F7FE;">
                    <h3 style="margin-bottom: 20px; color: #EE5D50;">Danger Zone</h3>
                    <p style="font-size: 14px; color: var(--text-muted); margin-bottom: 20px;">
                        Once you log out, you will need to enter your credentials again to access the dashboard.
                    </p>
                    <form action="<%= request.getContextPath() %>/UserServlet" method="post">
                        <input type="hidden" name="action" value="logout">
                        <button type="submit" class="btn" style="background: #EE5D50; color: white;">
                            Terminate Session
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>