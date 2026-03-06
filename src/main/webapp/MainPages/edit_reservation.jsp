<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="models.Reservation, java.util.List, models.RoomType" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Booking - Ocean View</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/MainPages/dashboard.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body style="display: flex; justify-content: center; align-items: center; height: 100vh; background-color: #F4F7FE; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 0;">

    <% 
    Reservation res = (Reservation) request.getAttribute("reservation"); 
    List<RoomType> roomTypes = (List<RoomType>) request.getAttribute("roomTypes");
    
    if (res != null) { 
    %>
    <div style="background: white; padding: 40px; border-radius: 15px; width: 400px; box-shadow: 0 10px 25px rgba(0,0,0,0.05);">
        
        <div style="text-align: center; margin-bottom: 25px;">
            <div style="width: 50px; height: 50px; background: #E0E7FF; color: #4318FF; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 20px; margin: 0 auto 10px;">
                <i class="fa-solid fa-calendar-day"></i>
            </div>
            <h2 style="margin: 0; color: #2B3674; font-size: 22px;">Edit Reservation</h2>
            <p style="margin: 5px 0 0; color: #A3AED0; font-size: 14px;">RES-<%= res.getReservationId() %> • <%= res.getGuestName() != null ? res.getGuestName() : "Guest" %></p>
        </div>
        
        <form action="<%= request.getContextPath() %>/ReservationServlet" method="post" style="display: flex; flex-direction: column; gap: 20px;">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="<%= res.getReservationId() %>">
            
            <div>
                <label style="font-size: 13px; font-weight: 600; color: #1E293B;">Room Type</label>
                <select name="roomTypeId" required style="width: 100%; padding: 10px; margin-top: 5px; border: 1px solid #E2E8F0; border-radius: 8px; box-sizing: border-box; font-family: inherit; background-color: white;">
                    <% if (roomTypes != null) {
                        for (RoomType rt : roomTypes) {
                            // Pre-select the room the guest currently has
                            boolean isSelected = (rt.getTypeId() == res.getRoomTypeId());
                    %>
                            <option value="<%= rt.getTypeId() %>" <%= isSelected ? "selected" : "" %>>
                                <%= rt.getTypeName() %> ($<%= String.format("%.2f", rt.getPricePerNight()) %> / night)
                            </option>
                    <%  }
                       } %>
                </select>
            </div>

            <div>
                <label style="font-size: 13px; font-weight: 600; color: #1E293B;">Check-In Date</label>
                <input type="date" name="checkIn" value="<%= res.getCheckInDate() %>" required style="width: 100%; padding: 10px; margin-top: 5px; border: 1px solid #E2E8F0; border-radius: 8px; box-sizing: border-box; font-family: inherit;">
            </div>
            
            <div>
                <label style="font-size: 13px; font-weight: 600; color: #1E293B;">Check-Out Date</label>
                <input type="date" name="checkOut" value="<%= res.getCheckOutDate() %>" required style="width: 100%; padding: 10px; margin-top: 5px; border: 1px solid #E2E8F0; border-radius: 8px; box-sizing: border-box; font-family: inherit;">
            </div>
            
            <div style="background: #FFF9E5; padding: 12px; border-radius: 8px; border-left: 4px solid #FFCE20;">
                <p style="margin: 0; font-size: 12px; color: #B45309;">
                    <i class="fa-solid fa-circle-info"></i> Changing the room or dates will automatically recalculate the guest's unpaid bill.
                </p>
            </div>
            
            <button type="submit" style="background: #4318FF; color: white; border: none; padding: 12px; border-radius: 8px; font-weight: 600; cursor: pointer; transition: opacity 0.2s;">
                Save Changes
            </button>
            <a href="<%= request.getContextPath() %>/DashboardServlet" style="text-align: center; color: #64748B; text-decoration: none; font-size: 14px; font-weight: 600;">Cancel</a>
        </form>
    </div>
    <% } else { %>
        <div style="text-align: center; background: white; padding: 40px; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.05);">
            <div style="width: 50px; height: 50px; background: #FEE2E2; color: #EF4444; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 20px; margin: 0 auto 10px;">
                <i class="fa-solid fa-triangle-exclamation"></i>
            </div>
            <h2 style="margin: 0 0 15px 0; color: #2B3674;">Reservation not found.</h2>
            <a href="<%= request.getContextPath() %>/DashboardServlet" style="color: #4318FF; font-weight: 600; text-decoration: none;">Return to Dashboard</a>
        </div>
    <% } %>

</body>
</html>