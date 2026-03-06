<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="models.Guest" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Edit Guest - Ocean View Resort</title>
            <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/dashboard.css">
            <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/add_reservation.css">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
            <style>
                .form-card {
                    background: white;
                    padding: 30px;
                    border-radius: 20px;
                    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
                    max-width: 600px;
                    margin: 20px 0;
                }

                .card-header {
                    display: flex;
                    align-items: center;
                    gap: 10px;
                    margin-bottom: 25px;
                    font-size: 18px;
                    font-weight: 700;
                    color: #2B3674;
                    border-bottom: 1px solid #F4F7FE;
                    padding-bottom: 15px;
                }

                .input-group {
                    margin-bottom: 20px;
                }

                .input-group label {
                    display: block;
                    margin-bottom: 8px;
                    font-size: 13px;
                    font-weight: 600;
                    color: #2B3674;
                }

                .input-group input,
                .input-group textarea {
                    width: 100%;
                    padding: 12px 15px;
                    border: 1px solid #E0E5F2;
                    border-radius: 12px;
                    font-size: 14px;
                    font-family: inherit;
                    transition: all 0.3s;
                }

                .input-group input:focus,
                .input-group textarea:focus {
                    border-color: #4318FF;
                    outline: none;
                    box-shadow: 0 0 0 4px rgba(67, 24, 255, 0.1);
                }

                .form-row {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 20px;
                }

                .action-bar {
                    margin-top: 30px;
                    display: flex;
                    gap: 15px;
                }

                .btn-save {
                    background: #4318FF;
                    color: white;
                    border: none;
                    padding: 12px 25px;
                    border-radius: 12px;
                    font-weight: 700;
                    cursor: pointer;
                    display: flex;
                    align-items: center;
                    gap: 8px;
                    transition: all 0.3s;
                }

                .btn-save:hover {
                    background: #3311CC;
                    transform: translateY(-2px);
                    box-shadow: 0 4px 12px rgba(67, 24, 255, 0.3);
                }

                .btn-cancel {
                    background: #F4F7FE;
                    color: #2B3674;
                    border: none;
                    padding: 12px 25px;
                    border-radius: 12px;
                    font-weight: 700;
                    cursor: pointer;
                    transition: all 0.3s;
                }

                .btn-cancel:hover {
                    background: #E0E5F2;
                }
            </style>
        </head>

        <body>
            <% Guest guest=(Guest) request.getAttribute("guest"); if (guest==null) {
                response.sendRedirect(request.getContextPath() + "/GuestServlet" ); return; } %>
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
                            <h1 style="margin:0; font-size: 24px; color: #2B3674;">Edit Guest Profile</h1>
                            <p style="color: #A3AED0; margin: 5px 0 0 0; font-size: 14px;">Update information for guest
                                #G-<%= guest.getGuestId() %>.</p>
                        </div>
                    </div>

                    <form action="<%= request.getContextPath() %>/GuestServlet?action=update" method="post">
                        <input type="hidden" name="id" value="<%= guest.getGuestId() %>">

                        <div class="form-card">
                            <div class="card-header">
                                <i class="fa-solid fa-user-pen" style="color: #4318FF;"></i> Personal Information
                            </div>

                            <div class="input-group">
                                <label>Full Name</label>
                                <input type="text" name="fullName" value="<%= guest.getFullName() %>" required
                                    placeholder="Enter guest full name">
                            </div>

                            <div class="form-row">
                                <div class="input-group">
                                    <label>Email Address</label>
                                    <input type="email" name="email" value="<%= guest.getEmail() %>" required
                                        placeholder="example@email.com">
                                </div>
                                <div class="input-group">
                                    <label>Phone Number</label>
                                    <input type="tel" name="phone" value="<%= guest.getContactNumber() %>" required
                                        placeholder="+94 7X XXX XXXX">
                                </div>
                            </div>

                            <div class="input-group">
                                <label>Residential Address</label>
                                <textarea name="address" rows="3" required
                                    placeholder="Enter full address"><%= guest.getAddress() %></textarea>
                            </div>

                            <div class="action-bar">
                                <button type="submit" class="btn-save">
                                    <i class="fa-solid fa-floppy-disk"></i> Save Changes
                                </button>
                                <button type="button" class="btn-cancel"
                                    onclick="window.location.href='<%= request.getContextPath() %>/GuestServlet'">
                                    Cancel
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
        </body>

        </html>