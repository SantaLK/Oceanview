<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Analytics & Reports - Ocean View Resort</title>
        <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/dashboard.css">
        <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/reports.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    </head>

    <body>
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
                    <li><a href="<%= request.getContextPath() %>/ReportServlet" class="nav-item active">
                            <i class="fa-solid fa-chart-pie"></i> Reports</a></li>
                </ul>
            </div>
            <ul class="nav-links">
                <li><a href="<%= request.getContextPath() %>/user_manual.jsp" class="nav-item"><i
                            class="fa-regular fa-circle-question"></i> Help Center</a></li>
                <li><a href="#" class="nav-item"><i class="fa-solid fa-gear"></i> Settings</a></li>
            </ul>
        </div>

        <div class="main-content">
            <div class="top-bar">
                <div>
                    <h1 style="margin:0; font-size: 24px; color: #2B3674;">Performance Analytics</h1>
                    <p style="color: #A3AED0; margin: 5px 0 0 0; font-size: 14px;">Overview of hotel performance and
                        revenue.</p>
                </div>
                <div
                    style="background: white; padding: 8px 15px; border-radius: 30px; display: flex; align-items: center; gap: 10px; color: #2B3674; font-weight: 600; font-size: 13px; box-shadow: 0 2px 5px rgba(0,0,0,0.05);">
                    <i class="fa-regular fa-calendar"></i> This Month <i class="fa-solid fa-chevron-down"
                        style="font-size: 10px; color: #A3AED0;"></i>
                </div>
            </div>

            <div class="stats-grid" style="grid-template-columns: repeat(3, 1fr);">
                <div class="stat-card">
                    <div class="icon-box" style="color: #4318FF; background: #F4F7FE;"><i
                            class="fa-solid fa-chart-line"></i></div>
                    <div class="stat-info">
                        <h4>Total Lifetime Revenue</h4>
                        <h2>$<%= (request.getAttribute("totalRevenue") !=null) ? String.format("%,.2f",
                                (Double)request.getAttribute("totalRevenue")) : "0.00" %>
                        </h2>
                        <span style="font-size: 11px; color: #05CD99; font-weight: 700;">Monthly: $<%=
                                String.format("%,.2f", (Double)request.getAttribute("monthlyRevenue")) %></span>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="icon-box" style="color: #05CD99; background: #E6FAF5;"><i
                            class="fa-solid fa-door-open"></i></div>
                    <div class="stat-info">
                        <h4>Occupancy Rate</h4>
                        <h2>
                            <%= (request.getAttribute("occupancyRate") !=null) ? request.getAttribute("occupancyRate")
                                : "88.4" %>%
                        </h2>
                        <span style="font-size: 11px; color: #05CD99; font-weight: 700;">+2.4%</span> <span
                            style="font-size: 11px; color: #A3AED0;">since last month</span>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="icon-box" style="color: #FFCE20; background: #FFF9E5;"><i class="fa-solid fa-star"></i>
                    </div>
                    <div class="stat-info">
                        <h4>Guest Satisfaction</h4>
                        <h2>
                            <%= (request.getAttribute("guestSatisfaction") !=null) ?
                                request.getAttribute("guestSatisfaction") : "4.8" %>/5
                        </h2>
                        <span style="font-size: 11px; color: #A3AED0;">Based on 124 reviews</span>
                    </div>
                </div>
            </div>

            <div class="reports-grid">
                <div class="chart-card">
                    <div class="card-title">
                        <h3>Revenue Trends</h3>
                    </div>
                    <div class="bar-chart-container">
                        <div class="bar-group">
                            <div class="bar" style="height: 150px;">
                                <div class="bar-fill" style="height: 40%;" data-value="$12k"></div>
                            </div><span class="bar-label">Jan</span>
                        </div>
                        <div class="bar-group">
                            <div class="bar" style="height: 150px;">
                                <div class="bar-fill" style="height: 55%;" data-value="$15k"></div>
                            </div><span class="bar-label">Feb</span>
                        </div>
                        <div class="bar-group">
                            <div class="bar" style="height: 150px;">
                                <div class="bar-fill" style="height: 80%;" data-value="$22k"></div>
                            </div><span class="bar-label">Mar</span>
                        </div>
                        <div class="bar-group">
                            <div class="bar" style="height: 150px;">
                                <div class="bar-fill" style="height: 95%;" data-value="$28k"></div>
                            </div><span class="bar-label">Apr</span>
                        </div>
                        <div class="bar-group">
                            <div class="bar" style="height: 150px;">
                                <div class="bar-fill" style="height: 70%;" data-value="$19k"></div>
                            </div><span class="bar-label">May</span>
                        </div>
                        <div class="bar-group">
                            <div class="bar" style="height: 150px;">
                                <div class="bar-fill" style="height: 60%;" data-value="$16k"></div>
                            </div><span class="bar-label">Jun</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>

    </html>