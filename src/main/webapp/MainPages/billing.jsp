<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List, models.Bill, models.Reservation" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Billing & Reports - Ocean View Resort</title>
            <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/dashboard.css">
            <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/billing.css">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        </head>

        <body>
<%@ include file="../WEB-INF/fragments/alerts_fragment.jsp" %>                <div class="sidebar">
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
                            <li><a href="<%= request.getContextPath() %>/GuestServlet" class="nav-item">
                                    <i class="fa-solid fa-users"></i> Guest Records</a></li>
                            <li><a href="<%= request.getContextPath() %>/BillingServlet" class="nav-item active">
                                    <i class="fa-solid fa-file-invoice-dollar"></i> Billing</a></li>
                            <li><a href="<%= request.getContextPath() %>/ReportServlet" class="nav-item">
                                    <i class="fa-solid fa-chart-pie"></i> Reports</a></li>
                        </ul>
                    </div>
                    <ul class="nav-links">
                        <li><a href="<%= request.getContextPath() %>/user_manual.jsp" class="nav-item"><i
                                    class="fa-regular fa-circle-question"></i> Help Center</a></li>
                    </ul>
                </div>

                <div class="main-content">
                    <div class="page-header">
                        <div class="page-title">
                            <h1>Billing & Reports</h1>
                            <p>Process checkout invoices and monitor property performance.</p>
                        </div>
                    </div>

                    <div class="bill-search-card">
                        <i class="fa-solid fa-magnifying-glass" style="color: #2563EB;"></i>
                        <div style="font-weight: 600; color: #1E293B;">Calculate & Print Bill</div>
                        <form action="<%= request.getContextPath() %>/BillingServlet" method="get"
                            style="display: flex; flex: 1; gap: 15px; align-items: center;">
                            <div class="search-input-wrapper">
                                <i class="fa-solid fa-barcode" style="color: #94A3B8; margin-right: 10px;"></i>
                                <input type="text" name="resId" placeholder="Enter Reservation Number (e.g. 1)">
                            </div>
                            <button type="submit" class="btn-find">Find Reservation</button>
                        </form>
                    </div>

                    <div class="billing-grid">
                        <div class="left-col">
                            <div class="invoice-card">
                                <% Bill bill=(Bill) request.getAttribute("bill"); Reservation res=(Reservation)
                                    request.getAttribute("reservation"); String error=(String)
                                    request.getAttribute("error"); if (bill !=null && res !=null) { %>
                                    <div class="invoice-header">
                                        <div>
                                            <div
                                                style="font-size: 11px; color: #64748B; text-transform: uppercase; font-weight: 700; margin-bottom: 5px;">
                                                Invoice Summary</div>
                                            <h2 style="margin: 0; color: #1E293B;">
                                                <%= res.getGuestName() !=null ? res.getGuestName() : "Unknown Guest" %>
                                            </h2>
                                            <div style="font-size: 13px; color: #64748B; margin-top: 5px;">RES-<%=
                                                    res.getReservationId() %> | Checkout: <%= res.getCheckOutDate() %>
                                            </div>
                                        </div>
                                        <div class="badge-ready">
                                            <i class="fa-solid fa-check"></i>
                                            <%= "Paid" .equals(bill.getPaymentStatus()) ? "Paid" : "Ready to Settle" %>
                                        </div>
                                    </div>

                                    <table class="invoice-table">
                                        <thead>
                                            <tr>
                                                <th width="40%">Description</th>
                                                <th width="20%">Units</th>
                                                <th width="20%">Rate</th>
                                                <th width="20%" style="text-align: right;">Amount</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td>
                                                    <div style="font-weight: 600;">
                                                        <%= res.getRoomTypeName() !=null ? res.getRoomTypeName()
                                                            : "Room" %>
                                                    </div>
                                                    <div style="font-size: 12px; color: #94A3B8;">Room Charges</div>
                                                </td>
                                                <td>
                                                    <%= bill.getTotalNights() %> Nights
                                                </td>
                                                <td>-</td>
                                                <td class="amount">$<%= String.format("%.2f", bill.getRoomCharge()) %>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <div style="font-weight: 600;">Service Charge</div>
                                                    <div style="font-size: 12px; color: #94A3B8;">Staff & Facility Fee
                                                    </div>
                                                </td>
                                                <td>1</td>
                                                <td>$50.00</td>
                                                <td class="amount">$<%= String.format("%.2f", bill.getServiceCharge())
                                                        %>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>

                                    <div class="invoice-footer">
                                        <div class="total-row"><span>Subtotal</span><span>$<%= String.format("%.2f",
                                                    bill.getRoomCharge() + bill.getServiceCharge()) %></span></div>
                                        <div class="total-row"><span>Taxes (12%)</span><span>$<%= String.format("%.2f",
                                                    bill.getTaxAmount()) %></span></div>
                                        <div class="total-row" style="margin-top: 10px; align-items: center;">
                                            <span style="font-weight: 700; color: #1E293B;">Total Due</span>
                                            <span class="final-total">$<%= String.format("%.2f", bill.getTotalAmount())
                                                    %>
                                            </span>
                                        </div>
                                    </div>

                                    <div class="invoice-actions">
                                        <button class="btn-outline" onclick="window.print()"><i
                                                class="fa-solid fa-print"></i> Print PDF</button>
                                        <form action="<%= request.getContextPath() %>/BillingServlet" method="post"
                                            style="display:inline;">
                                            <input type="hidden" name="action" value="pay">
                                            <input type="hidden" name="reservationId"
                                                value="<%= res.getReservationId() %>">
                                            <button type="submit" class="btn-find" <%="Paid"
                                                .equals(bill.getPaymentStatus()) ? "disabled style='opacity:0.5;'" : ""
                                                %>
                                                ><i class="fa-solid fa-file-invoice"></i> Mark as Paid</button>
                                        </form>
                                    </div>
                                    <% } else { %>
                                        <div style="padding: 40px; text-align: center; color: #64748B;">
                                            <i class="fa-solid fa-file-invoice-dollar"
                                                style="font-size: 40px; margin-bottom: 20px; opacity: 0.5;"></i>
                                            <h3>No Invoice Loaded</h3>
                                            <p>
                                                <%= error !=null ? error
                                                    : "Search for a reservation ID or select one from the list below to generate a bill."
                                                    %>
                                            </p>
                                        </div>
                                        <% } %>
                            </div>
                        </div>

                        <div class="right-col">
                            <div class="report-widget">
                                <div class="widget-title">Daily Occupancy <i class="fa-solid fa-bed"
                                        style="color: #2563EB; font-size: 16px;"></i></div>
                                <div class="big-stat">
                                    <%= request.getAttribute("occupancyRate") !=null ?
                                        request.getAttribute("occupancyRate") : "0.0" %>%
                                </div>
                                <div
                                    style="display: flex; justify-content: space-between; margin-top: 20px; font-size: 10px; color: #94A3B8;">
                                    <span>Mon</span><span>Tue</span><span>Wed</span><span>Thu</span><span
                                        style="color:#2563EB; font-weight:700;">Fri</span><span>Sat</span><span>Sun</span>
                                </div>
                            </div>
                            <div class="report-widget">
                                <div class="widget-title">Monthly Revenue <span
                                        style="color: #10B981; background: #DCFCE7; padding: 2px 6px; border-radius: 4px;"><i
                                            class="fa-solid fa-arrow-trend-up"></i></span></div>
                                <div class="big-stat">$<%= request.getAttribute("monthlyRevenue") !=null ?
                                        String.format("%,.2f", (Double)request.getAttribute("monthlyRevenue")) : "0.00"
                                        %>
                                </div>
                                <div style="font-size: 12px; color: #64748B; margin-bottom: 5px;">Current Month
                                    Performance
                                </div>
                                <div class="progress-bar">
                                    <div class="progress-fill" style="width: 75%;"></div>
                                </div>
                                <a href="<%= request.getContextPath() %>/ReportServlet"
                                    style="display: block; text-align: center; text-decoration: none; width: 100%; margin-top: 15px; padding: 10px; background: #F1F5F9; border: none; border-radius: 8px; font-weight: 600; color: #475569; cursor: pointer;">View
                                    Full Report</a>
                            </div>
                        </div>
                    </div>

                    <div class="invoice-card" style="margin-top: 30px;">
                        <div class="invoice-header">
                            <h2 style="margin: 0; color: #1E293B;">Recent Bookings</h2>
                            <div style="font-size: 12px; color: #64748B;">Process invoices for these reservations</div>
                        </div>
                        <table class="invoice-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Guest Name</th>
                                    <th>Room Type</th>
                                    <th>Dates</th>
                                    <th>Status</th>
                                    <th style="text-align: right;">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% List<Reservation> allReservations = (List<Reservation>)
                                        request.getAttribute("allReservations");
                                        if (allReservations != null && !allReservations.isEmpty()) {
                                        for (Reservation r : allReservations) {
                                        %>
                                        <tr>
                                            <td>RES-<%= r.getReservationId() %>
                                            </td>
                                            <td style="font-weight: 600;">
                                                <%= r.getGuestName() !=null ? r.getGuestName() : "N/A" %>
                                            </td>
                                            <td>
                                                <%= r.getRoomTypeName() !=null ? r.getRoomTypeName() : "N/A" %>
                                            </td>
                                            <td>
                                                <%= r.getCheckInDate() %> - <%= r.getCheckOutDate() %>
                                            </td>
                                            <td>
                                                <span
                                                    style="background: #E0F2FE; color: #0369A1; padding: 4px 8px; border-radius: 4px; font-size: 11px; font-weight: 700;">
                                                    <%= r.getStatus() !=null ? r.getStatus() : "Unknown" %>
                                                </span>
                                            </td>
                                            <td style="text-align: right;">
                                                <a href="<%= request.getContextPath() %>/BillingServlet?resId=<%= r.getReservationId() %>"
                                                    class="btn-find"
                                                    style="padding: 5px 12px; font-size: 12px; text-decoration: none;">Create
                                                    Bill</a>
                                            </td>
                                        </tr>
                                        <% } } else { %>
                                            <tr>
                                                <td colspan="6"
                                                    style="text-align: center; color: #94A3B8; padding: 20px;">
                                                    No recent bookings found.</td>
                                            </tr>
                                            <% } %>
                            </tbody>
                        </table>
                    </div>

                    <% List<Bill> allBills = (List<Bill>) request.getAttribute("allBills");
                            if (allBills != null && !allBills.isEmpty()) {
                            %>
                            <div class="invoice-card" style="margin-top: 30px;">
                                <div class="invoice-header">
                                    <h2 style="margin: 0; color: #1E293B;">Settled Bills</h2>
                                </div>
                                <table class="invoice-table">
                                    <thead>
                                        <tr>
                                            <th>Bill ID</th>
                                            <th>RES ID</th>
                                            <th>Total Amount</th>
                                            <th>Status</th>
                                            <th>Date</th>
                                            <th style="text-align: right;">Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Bill b : allBills) { %>
                                            <tr>
                                                <td>#<%= b.getBillId() %>
                                                </td>
                                                <td>RES-<%= b.getReservationId() %>
                                                </td>
                                                <td class="amount">$<%= String.format("%.2f", b.getTotalAmount()) %>
                                                </td>
                                                <td>
                                                    <span style="background: <%= " Paid".equals(b.getPaymentStatus())
                                                        ? "#DCFCE7" : "#FEE2E2" %>; color: <%= "Paid"
                                                            .equals(b.getPaymentStatus()) ? "#166534" : "#991B1B" %>;
                                                            padding: 4px 8px; border-radius: 4px; font-size: 11px;
                                                            font-weight: 700;">
                                                            <%= b.getPaymentStatus() %>
                                                    </span>
                                                </td>
                                                <td>
                                                    <%= b.getPaymentDate() !=null ? b.getPaymentDate() : "Pending" %>
                                                </td>
                                                <td style="text-align: right;">
                                                    <a href="<%= request.getContextPath() %>/BillingServlet?resId=<%= b.getReservationId() %>"
                                                        style="color: #2563EB; font-weight: 600; text-decoration: none;">View</a>
                                                </td>
                                            </tr>
                                            <% } %>
                                    </tbody>
                                </table>
                            </div>
                            <% } %>
                </div>
        </body>

        </html>