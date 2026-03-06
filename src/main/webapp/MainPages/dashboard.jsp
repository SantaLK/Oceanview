<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Dashboard - Ocean View Resort</title>
        <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/dashboard.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            /* CSS for the new Action Buttons */
            .action-btn {
                border: none;
                padding: 6px 10px;
                border-radius: 6px;
                cursor: pointer;
                font-size: 12px;
                font-weight: 600;
                color: white;
                text-decoration: none;
                display: inline-flex;
                align-items: center;
                gap: 5px;
                transition: opacity 0.2s;
            }

            .action-btn:hover {
                opacity: 0.8;
            }

            .check-out-btn {
                background-color: #FFCE20;
                color: #2B3674;
            }

            .edit-btn {
                background-color: #4318FF;
            }
        </style>
    </head>

    <body>
        <%@ include file="../WEB-INF/fragments/alerts_fragment.jsp" %>
            <div class="sidebar">
                <div>
                    <div class="brand">
                        <i class="fa-solid fa-hotel brand-icon"></i> Ocean View
                    </div>
                    <ul class="nav-links">
                        <li><a href="<%= request.getContextPath() %>/DashboardServlet" class="nav-item active"><i
                                    class="fa-solid fa-border-all"></i> Dashboard</a></li>
                        <li><a href="<%= request.getContextPath() %>/MainPages/add_reservation.jsp" class="nav-item"><i
                                    class="fa-solid fa-plus-circle"></i> New Reservation</a></li>
                        <li><a href="<%= request.getContextPath() %>/GuestServlet" class="nav-item"><i
                                    class="fa-solid fa-users"></i> Guest Records</a></li>
                        <li><a href="<%= request.getContextPath() %>/BillingServlet" class="nav-item"><i
                                    class="fa-solid fa-file-invoice-dollar"></i> Billing</a></li>
                        <li><a href="<%= request.getContextPath() %>/ReportServlet" class="nav-item"><i
                                    class="fa-solid fa-chart-pie"></i> Reports</a></li>
                    </ul>
                </div>
                <ul class="nav-links">
                    <li><a href="<%= request.getContextPath() %>/user_manual.jsp" class="nav-item"><i
                                class="fa-regular fa-circle-question"></i> Help Center</a></li>
                    <li><a href="<%= request.getContextPath() %>/UserServlet?action=settings" class="nav-item"><i
                                class="fa-solid fa-gear"></i> Settings</a></li>
                </ul>
            </div>

            <div class="main-content">
                <div class="top-bar">
                    <div class="search-bar">
                        <i class="fa-solid fa-magnifying-glass"></i>
                        <input type="text" placeholder="Search guests, rooms, or invoices...">
                    </div>
                    <div class="user-profile"
                        onclick="window.location.href='<%= request.getContextPath() %>/UserServlet?action=settings'"
                        style="cursor: pointer;">
                        <i class="fa-regular fa-bell" style="font-size: 20px; color: #A3AED0;"></i>
                        <div class="user-info">
                            <span class="user-name">
                                <%= session.getAttribute("username") %>
                            </span>
                            <span class="user-role">General Manager</span>
                        </div>
                        <img src="https://ui-avatars.com/api/?name=<%= session.getAttribute(" username")
                            %>&background=0D8ABC&color=fff" class="avatar">
                    </div>
                </div>

                <div class="greeting-section">
                    <h1>Good morning, <%= session.getAttribute("username") %>
                    </h1>
                    <p>Here's what's happening at Ocean View Resort today.</p>
                </div>

                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="icon-box" style="color: #4318FF; background: #F4F7FE;"><i
                                class="fa-solid fa-arrow-right-to-bracket"></i></div>
                        <div class="stat-info">
                            <h4>Check-ins</h4>
                            <h2>
                                <%= request.getAttribute("checkIns") !=null ? request.getAttribute("checkIns") : 8 %>
                            </h2>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="icon-box" style="color: #FFCE20; background: #FFF9E5;"><i
                                class="fa-solid fa-arrow-right-from-bracket"></i></div>
                        <div class="stat-info">
                            <h4>Check-outs</h4>
                            <h2>
                                <%= request.getAttribute("checkOuts") !=null ? request.getAttribute("checkOuts") : 5 %>
                            </h2>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="icon-box" style="color: #05CD99; background: #E6FAF5;"><i
                                class="fa-solid fa-bed"></i>
                        </div>
                        <div class="stat-info">
                            <h4>Available Rooms</h4>
                            <h2>
                                <%= request.getAttribute("availableRooms") !=null ?
                                    request.getAttribute("availableRooms") : 45 %>
                            </h2>
                        </div>
                    </div>
                    <div class="stat-card blue">
                        <div class="icon-box"><i class="fa-solid fa-wallet"></i></div>
                        <div class="stat-info">
                            <h4>Total Revenue</h4>
                            <h2>$<%= request.getAttribute("totalRevenue") !=null ? String.format("%.2f",
                                    request.getAttribute("totalRevenue")) : "12,450.80" %>
                            </h2>
                        </div>
                    </div>
                </div>

                <div class="table-container">
                    <div class="table-header">
                        <h3>Recent Reservations</h3>
                        <a href="#"
                            style="color: #4318FF; text-decoration: none; font-weight: 700; font-size: 14px;">View
                            All</a>
                    </div>
                    <table class="styled-table">
                        <thead>
                            <tr>
                                <th>GUEST NAME</th>
                                <th>ROOM TYPE</th>
                                <th>STAY DATES</th>
                                <th>STATUS</th>
                                <th>ACTIONS</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% java.util.List<models.Reservation> list = (java.util.List<models.Reservation>)
                                    request.getAttribute("recentReservations");
                                    if (list != null && !list.isEmpty()) {
                                    for (models.Reservation r : list) {
                                    %>
                                    <tr>
                                        <td>
                                            <div style="display: flex; align-items: center; gap: 10px;">
                                                <div
                                                    style="width: 30px; height: 30px; background: #E0E5F2; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 12px; font-weight: bold; color: #2B3674;">
                                                    <%= r.getGuestName() !=null ? r.getGuestName().substring(0,
                                                        1).toUpperCase() : "?" %>
                                                </div>
                                                <%= r.getGuestName() !=null ? r.getGuestName() : "Unknown Guest" %>
                                            </div>
                                        </td>
                                        <td>
                                            <%= r.getRoomTypeName() !=null ? r.getRoomTypeName() : "N/A" %>
                                        </td>
                                        <td>
                                            <%= r.getCheckInDate() %> to <%= r.getCheckOutDate() %>
                                        </td>
                                        <td>
                                            <% String statusClass="pending" ; if
                                                ("Confirmed".equalsIgnoreCase(r.getStatus())) statusClass="confirmed" ;
                                                else if ("Checked Out".equalsIgnoreCase(r.getStatus()))
                                                statusClass="checked-out" ; %>
                                                <span class="status <%= statusClass %>">
                                                    <%= r.getStatus() !=null ? r.getStatus() : "Pending" %>
                                                </span>
                                        </td>
                                        <td style="display: flex; gap: 8px;">


                                            <% if ("Checked In".equalsIgnoreCase(r.getStatus())) { %>
                                                <form action="<%= request.getContextPath() %>/ReservationServlet"
                                                    method="post" style="display:inline;">
                                                    <input type="hidden" name="action" value="checkOut">
                                                    <input type="hidden" name="id" value="<%= r.getReservationId() %>">
                                                    <button type="submit" class="action-btn check-out-btn"
                                                        title="Check Out">
                                                        <i class="fa-solid fa-arrow-right-from-bracket"></i> Out
                                                    </button>
                                                </form>
                                                <% } %>

                                                    <% if (!"Checked Out".equalsIgnoreCase(r.getStatus()) &&
                                                        !"Cancelled".equalsIgnoreCase(r.getStatus())) { %>
                                                        <a href="<%= request.getContextPath() %>/ReservationServlet?action=edit&id=<%= r.getReservationId() %>"
                                                            class="action-btn edit-btn" title="Edit Booking">
                                                            <i class="fa-solid fa-pen"></i> Edit
                                                        </a>
                                                        <% } %>

                                        </td>
                                    </tr>
                                    <% } } else { %>
                                        <tr>
                                            <td colspan="5" style="text-align: center; padding: 20px; color: #A3AED0;">
                                                No
                                                recent reservations found.</td>
                                        </tr>
                                        <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
    </body>

    </html>