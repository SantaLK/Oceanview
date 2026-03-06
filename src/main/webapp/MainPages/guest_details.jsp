<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="models.Guest, models.Reservation, java.util.List" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Guest Details - Ocean View Resort</title>
            <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/dashboard.css">
            <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/guest_records.css">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
            <style>
                .details-grid {
                    display: grid;
                    grid-template-columns: 1fr 2fr;
                    gap: 20px;
                    margin-top: 20px;
                }

                .info-card {
                    background: white;
                    padding: 24px;
                    border-radius: 20px;
                    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
                }

                .info-item {
                    margin-bottom: 20px;
                }

                .info-label {
                    color: #A3AED0;
                    font-size: 11px;
                    font-weight: 600;
                    text-transform: uppercase;
                    margin-bottom: 4px;
                    letter-spacing: 0.5px;
                }

                .info-value {
                    color: #2B3674;
                    font-size: 15px;
                    font-weight: 700;
                }

                .history-card {
                    background: white;
                    padding: 24px;
                    border-radius: 20px;
                    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
                }

                .history-header {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 20px;
                }

                .history-title {
                    margin: 0;
                    color: #2B3674;
                    font-size: 18px;
                    font-weight: 700;
                }
            </style>
        </head>

        <body>
            <% Guest guest=(Guest) request.getAttribute("guest"); List<Reservation> reservations = (List<Reservation>)
                    request.getAttribute("reservations");
                    if (guest == null) {
                    response.sendRedirect(request.getContextPath() + "/GuestServlet");
                    return;
                    }
                    %>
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
                    </div>

                    <div class="main-content">
                        <div class="report-header">
                            <div>
                                <h1 style="margin:0; font-size: 24px; color: #2B3674;">Guest Profile</h1>
                                <p style="color: #A3AED0; margin: 5px 0 0 0; font-size: 14px;">Detailed information and
                                    booking history for <%= guest.getFullName() %>.</p>
                            </div>
                            <div style="display: flex; gap: 12px;">
                                <button class="export-btn" style="background: #F4F7FE; color: #2B3674;"
                                    onclick="window.location.href='<%= request.getContextPath() %>/GuestServlet?action=edit&id=<%= guest.getGuestId() %>'">
                                    <i class="fa-solid fa-pen"></i> Edit Profile
                                </button>
                                <button class="export-btn"
                                    onclick="window.location.href='<%= request.getContextPath() %>/GuestServlet'">
                                    <i class="fa-solid fa-arrow-left"></i> Back to List
                                </button>
                            </div>
                        </div>

                        <div class="details-grid">
                            <div class="info-card">
                                <div
                                    style="text-align: center; margin-bottom: 30px; padding-bottom: 20px; border-bottom: 1px solid #F4F7FE;">
                                    <% String avatarName=guest.getFullName().replace(" ", " +"); %>
                                        <img src="https://ui-avatars.com/api/?name=<%= avatarName %>&background=4318FF&color=fff&size=100"
                                            style="border-radius: 50%; margin-bottom: 15px; box-shadow: 0 4px 10px rgba(67, 24, 255, 0.2);">
                                        <h2 style="color: #2B3674; margin: 0; font-size: 20px;">
                                            <%= guest.getFullName() %>
                                        </h2>
                                        <p style="color: #A3AED0; margin: 5px 0; font-size: 13px; font-weight: 500;">
                                            Guest ID: #G-<%= guest.getGuestId() %>
                                        </p>
                                </div>

                                <div class="info-item">
                                    <div class="info-label">Email Address</div>
                                    <div class="info-value">
                                        <%= guest.getEmail() %>
                                    </div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Phone Number</div>
                                    <div class="info-value">
                                        <%= guest.getContactNumber() %>
                                    </div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Address</div>
                                    <div class="info-value">
                                        <%= guest.getAddress() %>
                                    </div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Member Since</div>
                                    <div class="info-value">
                                        <%= (guest.getCreatedAt() !=null) ? guest.getCreatedAt().toString().substring(0,
                                            10) : "N/A" %>
                                    </div>
                                </div>
                            </div>

                            <div class="history-card">
                                <div class="history-header">
                                    <h3 class="history-title">Reservation History</h3>
                                    <span style="font-size: 12px; color: #A3AED0; font-weight: 600;">
                                        <%= (reservations !=null) ? reservations.size() : 0 %> Total Bookings
                                    </span>
                                </div>

                                <table class="guest-table">
                                    <thead>
                                        <tr>
                                            <th width="15%">RES ID</th>
                                            <th width="30%">ROOM TYPE</th>
                                            <th width="20%">CHECK-IN</th>
                                            <th width="20%">CHECK-OUT</th>
                                            <th width="15%">STATUS</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% if (reservations !=null && !reservations.isEmpty()) { for (Reservation res :
                                            reservations) { String
                                            statusBadge=res.getStatus().toLowerCase().replace(" ", " -"); %>
                                            <tr>
                                                <td style="font-weight: 700; color: #4318FF;">#<%=
                                                        res.getReservationId() %>
                                                </td>
                                                <td>
                                                    <%= res.getRoomTypeName() %>
                                                </td>
                                                <td>
                                                    <%= res.getCheckInDate() %>
                                                </td>
                                                <td>
                                                    <%= res.getCheckOutDate() %>
                                                </td>
                                                <td><span class="badge <%= statusBadge %>" style="font-size: 10px;">
                                                        <%= res.getStatus() %>
                                                    </span></td>
                                            </tr>
                                            <% } } else { %>
                                                <tr>
                                                    <td colspan="5"
                                                        style="text-align: center; padding: 40px; color: #A3AED0;">No
                                                        reservation history found for this guest.</td>
                                                </tr>
                                                <% } %>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
        </body>

        </html>