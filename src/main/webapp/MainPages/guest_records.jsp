<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="models.Guest, java.util.List" %>
        <% if (request.getAttribute("guests")==null) { response.sendRedirect(request.getContextPath() + "/GuestServlet"
            ); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Guest Records - Ocean View Resort</title>
                <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/dashboard.css">
                <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/guest_records.css">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
                <script>
                    function confirmDelete(id) {
                        if (confirm("Are you sure you want to delete this guest record? This cannot be undone.")) {
                            window.location.href = '<%= request.getContextPath() %>/GuestServlet?action=delete&id=' + id;
                        }
                    }
                </script>
            </head>

            <body>
                <%@ include file="../WEB-INF/fragments/alerts_fragment.jsp" %>
                    <div class="sidebar">
                        <div>
                            <div class="brand">
                                <i class="fa-solid fa-hotel brand-icon"></i> Ocean View
                            </div>
                            <ul class="nav-links">
                                <li><a href="<%= request.getContextPath() %>/DashboardServlet" class="nav-item">
                                        <i class="fa-solid fa-border-all"></i> Dashboard</a></li>
                                <li><a href="<%= request.getContextPath() %>/MainPages/add_reservation.jsp"
                                        class="nav-item">
                                        <i class="fa-solid fa-plus-circle"></i> New Reservation</a></li>
                                <li><a href="<%= request.getContextPath() %>/GuestServlet" class="nav-item active">
                                        <i class="fa-solid fa-users"></i> Guest Records</a></li>
                                <li><a href="<%= request.getContextPath() %>/BillingServlet" class="nav-item">
                                        <i class="fa-solid fa-file-invoice-dollar"></i> Billing</a></li>
                                <li><a href="<%= request.getContextPath() %>/ReportServlet" class="nav-item">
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
                        <div class="report-header">
                            <div>
                                <h1 style="margin:0; font-size: 24px; color: #2B3674;">Guest Database</h1>
                                <p style="color: #A3AED0; margin: 5px 0 0 0; font-size: 14px;">View and manage
                                    registered
                                    guest profiles.</p>
                            </div>
                            <button class="export-btn" onclick="window.print()">
                                <i class="fa-solid fa-download"></i> Export Report
                            </button>
                        </div>

                        <div class="report-stats">
                            <div class="mini-card">
                                <div class="mini-icon" style="background: #E0E7FF; color: #4318FF;"><i
                                        class="fa-solid fa-users"></i></div>
                                <div>
                                    <h4 style="margin:0; color:#A3AED0; font-size:12px;">Total Guests</h4>
                                    <h2 style="margin:0; color:#2B3674; font-size:20px;">2,845</h2>
                                </div>
                            </div>
                            <div class="mini-card">
                                <div class="mini-icon" style="background: #E6FAF5; color: #05CD99;"><i
                                        class="fa-solid fa-user-plus"></i></div>
                                <div>
                                    <h4 style="margin:0; color:#A3AED0; font-size:12px;">New This Month</h4>
                                    <h2 style="margin:0; color:#2B3674; font-size:20px;">+124</h2>
                                </div>
                            </div>
                            <div class="mini-card">
                                <div class="mini-icon" style="background: #FFF9E5; color: #FFCE20;"><i
                                        class="fa-solid fa-crown"></i></div>
                                <div>
                                    <h4 style="margin:0; color:#A3AED0; font-size:12px;">VIP Members</h4>
                                    <h2 style="margin:0; color:#2B3674; font-size:20px;">58</h2>
                                </div>
                            </div>
                        </div>

                        <div class="report-container">
                            <div class="filter-bar">
                                <div class="search-bar"
                                    style="width: 100%; max-width: 300px; border: 1px solid #E0E5F2; padding: 10px 15px; border-radius: 10px; display: flex; align-items: center; background: #FFF;">
                                    <i class="fa-solid fa-magnifying-glass"
                                        style="color: #A3AED0; margin-right: 10px;"></i>
                                    <input type="text" placeholder="Search by name, email or ID..."
                                        style="border: none; outline: none; width: 100%; font-family: inherit;">
                                </div>
                                <select class="filter-select">
                                    <option>All Guests</option>
                                    <option>VIP Only</option>
                                    <option>Currently In-House</option>
                                </select>
                                <select class="filter-select">
                                    <option>Sort by: Recent</option>
                                    <option>Sort by: Name (A-Z)</option>
                                </select>
                            </div>

                            <table class="guest-table">
                                <thead>
                                    <tr>
                                        <th width="5%">ID</th>
                                        <th width="30%">GUEST NAME</th>
                                        <th width="20%">CONTACT</th>
                                        <th width="15%">LOCATION</th>
                                        <th width="10%">STATUS</th>
                                        <th width="20%">ACTION</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% List<Guest> guests = (List<Guest>) request.getAttribute("guests");
                                            if (guests != null && !guests.isEmpty()) {
                                            for (Guest g : guests) {
                                            String avatarName = g.getFullName().replace(" ", "+");
                                            %>
                                            <tr>
                                                <td>#G-<%= g.getGuestId() %>
                                                </td>
                                                <td>
                                                    <div class="guest-profile">
                                                        <img src="https://ui-avatars.com/api/?name=<%= avatarName %>&background=random&color=fff"
                                                            class="guest-avatar">
                                                        <div>
                                                            <div style="font-weight: 700; color: #2B3674;">
                                                                <%= g.getFullName() %>
                                                            </div>
                                                            <div style="font-size:11px; color:#A3AED0;">Joined <%=
                                                                    (g.getCreatedAt() !=null) ?
                                                                    g.getCreatedAt().toString().substring(0, 10) : "N/A"
                                                                    %>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <div style="color: #2B3674;">
                                                        <%= g.getContactNumber() %>
                                                    </div>
                                                    <div style="font-size:11px; color:#A3AED0;">
                                                        <%= g.getEmail() %>
                                                    </div>
                                                </td>
                                                <td>
                                                    <%= g.getAddress() %>
                                                </td>
                                                <td><span class="badge regular">Registered</span></td>
                                                <td>
                                                    <div style="display:flex; gap:8px;">
                                                        <a href="<%= request.getContextPath() %>/GuestServlet?action=view&id=<%= g.getGuestId() %>"
                                                            class="action-icon" title="View History">
                                                            <i class="fa-solid fa-eye"></i>
                                                        </a>
                                                        <a href="<%= request.getContextPath() %>/GuestServlet?action=edit&id=<%= g.getGuestId() %>"
                                                            class="action-icon" title="Edit Guest"
                                                            style="color: #2563EB; background: #EEF2FF;">
                                                            <i class="fa-solid fa-pen"></i>
                                                        </a>
                                                        <div onclick="confirmDelete(<%= g.getGuestId() %>)"
                                                            class="action-icon" title="Delete Record"
                                                            style="color: #DC2626; background: #FEF2F2; cursor: pointer;">
                                                            <i class="fa-solid fa-trash"></i>
                                                        </div>
                                                    </div>
                                                </td>
                                            </tr>
                                            <% } } else { %>
                                                <tr>
                                                    <td colspan="6" style="text-align: center; padding: 20px;">No guests
                                                        found.</td>
                                                </tr>
                                                <% } %>
                                </tbody>
                            </table>
                            <div
                                style="display: flex; justify-content: space-between; align-items: center; margin-top: 20px; color: #A3AED0; font-size: 13px;">
                                <div>Showing <%= (guests !=null) ? guests.size() : 0 %> Guests</div>
                            </div>
                        </div>
                    </div>
            </body>

            </html>