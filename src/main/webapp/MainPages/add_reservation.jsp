<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Add Reservation - Ocean View Resort</title>
        <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/dashboard.css">
        <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/add_reservation.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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
                                class="nav-item active">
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
                    <li><a href="<%= request.getContextPath() %>/user_manual.jsp" class="nav-item"><i
                                class="fa-regular fa-circle-question"></i> Help Center</a></li>
                    <li><a href="#" class="nav-item"><i class="fa-solid fa-gear"></i> Settings</a></li>
                </ul>
            </div>

            <div class="main-content">
                <div class="page-header">
                    <div class="page-title">
                        <h1>Add New Reservation</h1>
                        <p>Create a new booking for the upcoming season</p>
                    </div>
                </div>

                <form action="<%= request.getContextPath() %>/ReservationServlet" method="post">
                    <div class="reservation-container">
                        <div class="left-column">
                            <div class="form-card">
                                <div class="card-header">
                                    <i class="fa-solid fa-user" style="color: #2563EB;"></i> Guest Information
                                </div>
                                <div class="form-row">
                                    <div class="input-group">
                                        <label>First Name</label>
                                        <input type="text" name="firstName" placeholder="e.g. John" required>
                                    </div>
                                    <div class="input-group">
                                        <label>Last Name</label>
                                        <input type="text" name="lastName" placeholder="e.g. Doe" required>
                                    </div>
                                </div>
                                <div class="form-row">
                                    <div class="input-group">
                                        <label>Email Address</label>
                                        <input type="email" name="email" placeholder="john.doe@example.com" required>
                                    </div>
                                    <div class="input-group">
                                        <label>Phone Number</label>
                                        <input type="tel" name="phone" placeholder="+1 (555) 000-0000" required>
                                    </div>
                                </div>
                                <div class="input-group">
                                    <label>Mailing Address</label>
                                    <textarea name="address" rows="2" placeholder="Street, City, State, ZIP Code"
                                        required></textarea>
                                </div>
                            </div>

                            <div class="form-card">
                                <div class="card-header">
                                    <i class="fa-regular fa-calendar-check" style="color: #2563EB;"></i> Booking Details
                                </div>
                                <div class="input-group" style="margin-bottom: 16px;">
                                    <label>Room Type</label>
                                    <select name="roomType" id="roomSelect" onchange="updatePrice()">
                                        <option value="250">Ocean View Suite ($250/night)</option>
                                        <option value="150">Deluxe Room ($150/night)</option>
                                        <option value="100">Standard Room ($100/night)</option>
                                    </select>
                                </div>
                                <div class="form-row">
                                    <div class="input-group">
                                        <label>Check-In Date</label>
                                        <input type="date" name="checkIn" id="checkIn" required
                                            onchange="updatePrice()">
                                    </div>
                                    <div class="input-group">
                                        <label>Check-Out Date</label>
                                        <input type="date" name="checkOut" id="checkOut" required
                                            onchange="updatePrice()">
                                    </div>
                                </div>
                                <div class="form-row">
                                    <div class="input-group">
                                        <label>Number of Guests</label>
                                        <input type="number" name="guests" value="2" min="1">
                                    </div>
                                    <div class="input-group">
                                        <label>Special Requests</label>
                                        <input type="text" name="notes" placeholder="e.g. High floor, extra pillows">
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="right-column">
                            <div class="form-card">
                                <div class="card-header" style="font-size: 14px;">Room Availability</div>
                                <div class="availability-badge">
                                    <i class="fa-solid fa-circle-check"></i>
                                    <div>
                                        <div style="font-weight: 700;">Available</div>
                                        <div style="font-size: 11px; opacity: 0.8;">Selected rooms are ready.</div>
                                    </div>
                                </div>
                                <div class="price-breakdown">
                                    <div class="price-row"><span>Nightly Rate</span><span
                                            id="displayRate">$250.00</span>
                                    </div>
                                    <div class="price-row"><span>Duration</span><span id="displayNights">0 Nights</span>
                                    </div>
                                    <div class="price-row"><span>Taxes (10%)</span><span id="displayTax">$0.00</span>
                                    </div>
                                </div>
                                <div class="price-row total">
                                    <span>Total Estimate</span>
                                    <span class="total-amount" id="displayTotal">$0.00</span>
                                </div>
                            </div>
                            <div class="form-card" style="text-align: center;">
                                <img src="https://images.unsplash.com/photo-1571003123894-1f0594d2b5d9?q=80&w=1000&auto=format&fit=crop"
                                    class="room-preview-img">
                                <p class="quote-text">"Experience the finest coastal hospitality at Ocean View Resort."
                                </p>
                            </div>
                        </div>
                    </div>

                    <div class="action-bar">
                        <button type="button" class="btn-cancel"
                            onclick="window.location.href='<%= request.getContextPath() %>/DashboardServlet'">Cancel</button>
                        <button type="submit" class="btn-confirm">
                            <i class="fa-solid fa-check-circle"></i> Confirm Reservation
                        </button>
                    </div>
                </form>
            </div>

            <script>
                function updatePrice() {
                    const rate = parseFloat(document.getElementById("roomSelect").value);
                    const checkInVal = document.getElementById("checkIn").value;
                    const checkOutVal = document.getElementById("checkOut").value;
                    if (checkInVal && checkOutVal) {
                        const checkInDate = new Date(checkInVal);
                        const checkOutDate = new Date(checkOutVal);
                        if (checkOutDate > checkInDate) {
                            const diffTime = Math.abs(checkOutDate - checkInDate);
                            const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));
                            const subtotal = rate * diffDays;
                            const tax = subtotal * 0.10;
                            const total = subtotal + tax;
                            document.getElementById("displayRate").innerText = "$" + rate.toFixed(2);
                            document.getElementById("displayNights").innerText = diffDays + " Nights";
                            document.getElementById("displayTax").innerText = "$" + tax.toFixed(2);
                            document.getElementById("displayTotal").innerText = "$" + total.toLocaleString(undefined, { minimumFractionDigits: 2, maximumFractionDigits: 2 });
                            return;
                        }
                    }
                    document.getElementById("displayNights").innerText = "0 Nights";
                    document.getElementById("displayTotal").innerText = "$0.00";
                }
            </script>
    </body>

    </html>