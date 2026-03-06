package controller;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import daos.GuestDAO;
import daos.ReservationDAO;
import daos.RoomTypeDAO;
import daos.BillDAO;
import models.Guest;
import models.Reservation;
import models.RoomType;
import models.Bill;

@WebServlet("/ReservationServlet") 
public class ReservationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private GuestDAO guestDAO;
    private ReservationDAO reservationDAO;
    private RoomTypeDAO roomTypeDAO;
    private BillDAO billDAO;
    
    public void init() {
        guestDAO = new GuestDAO();
        reservationDAO = new ReservationDAO();
        roomTypeDAO = new RoomTypeDAO();
        billDAO = new BillDAO();
    }

    // Handles GET requests (like clicking the "Edit" link)
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Reservation res = reservationDAO.getReservationById(id);
            
            // ---> FIXED: Fetch room types so the edit dropdown populates properly!
            List<RoomType> roomTypes = roomTypeDAO.getAllRoomTypes();
            
            request.setAttribute("reservation", res);
            request.setAttribute("roomTypes", roomTypes);
            request.getRequestDispatcher("MainPages/edit_reservation.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/DashboardServlet");
        }
    }

    // Handles POST requests (Create, Check In, Check Out, Update)
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        // 1. HANDLE CHECK-IN
        if ("checkIn".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                boolean success = reservationDAO.updateReservationStatus(id, "Checked In");
                
                if (!success) {
                    System.out.println("ERROR: Database failed to update Check-In for ID: " + id);
                    request.getSession().setAttribute("errorMessage", "Failed to check in reservation.");
                } else {
                    request.getSession().setAttribute("successMessage", "Guest checked in successfully!");
                }
            } catch (Exception e) {
                e.printStackTrace();
                request.getSession().setAttribute("errorMessage", "Error during check-in: " + e.getMessage());
            }
            response.sendRedirect(request.getContextPath() + "/DashboardServlet");
            return;
        } 
        
        // 2. HANDLE CHECK-OUT
        else if ("checkOut".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                reservationDAO.updateReservationStatus(id, "Checked Out");
                request.getSession().setAttribute("successMessage", "Guest checked out successfully! Proceeding to billing.");
                response.sendRedirect(request.getContextPath() + "/BillingServlet?resId=" + id);
            } catch (Exception e) {
                e.printStackTrace();
                request.getSession().setAttribute("errorMessage", "Error during check-out: " + e.getMessage());
                response.sendRedirect(request.getContextPath() + "/DashboardServlet");
            }
            return;
        }
        
        // 3. HANDLE UPDATE (Edit Booking & Recalculate Bill)
        else if ("update".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                
                // ---> FIXED: Grab the newly selected Room Type from the form
                int roomTypeId = Integer.parseInt(request.getParameter("roomTypeId")); 
                
                Date checkIn = Date.valueOf(request.getParameter("checkIn"));
                Date checkOut = Date.valueOf(request.getParameter("checkOut"));
                
                // ---> FIXED: Call the updated DAO method that includes Room Type
                reservationDAO.updateReservationDetails(id, roomTypeId, checkIn, checkOut);
                
                // B. Recalculate the bill (Only if it exists and is still Unpaid)
                Reservation updatedRes = reservationDAO.getReservationById(id);
                Bill bill = billDAO.getBillByReservationId(id);
                
                if (bill != null && !"Paid".equals(bill.getPaymentStatus())) {
                    // Calculate new nights
                    long diffInMillies = Math.abs(updatedRes.getCheckOutDate().getTime() - updatedRes.getCheckInDate().getTime());
                    long diff = java.util.concurrent.TimeUnit.DAYS.convert(diffInMillies, java.util.concurrent.TimeUnit.MILLISECONDS);
                    int nights = (int) diff;
                    
                    // Calculate new money totals using the potentially new room type!
                    RoomType rt = roomTypeDAO.getRoomTypeById(updatedRes.getRoomTypeId());
                    double roomCharge = rt != null ? (rt.getPricePerNight() * nights) : 0;
                    double tax = roomCharge * 0.12;
                    double service = 50.00;
                    double total = roomCharge + tax + service;
                    
                    // Save new totals to the database
                    billDAO.updateBillAmounts(bill.getBillId(), nights, roomCharge, tax, service, total);
                }
                
                request.getSession().setAttribute("successMessage", "Reservation updated successfully!");
                response.sendRedirect(request.getContextPath() + "/DashboardServlet");
            } catch (Exception e) {
                e.printStackTrace();
                request.getSession().setAttribute("errorMessage", "Failed to update reservation: " + e.getMessage());
                response.sendRedirect(request.getContextPath() + "/DashboardServlet");
            }
            return;
        }
        
        // 4. HANDLE CREATION
        else {
            try {
                String firstName = request.getParameter("firstName");
                String lastName = request.getParameter("lastName");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");
                String address = request.getParameter("address");
                String checkInStr = request.getParameter("checkIn");
                String checkOutStr = request.getParameter("checkOut");
                String roomTypeStr = request.getParameter("roomType");

                // Server-side validation
                if (firstName == null || firstName.trim().isEmpty() ||
                    lastName == null || lastName.trim().isEmpty() ||
                    email == null || email.trim().isEmpty() ||
                    phone == null || phone.trim().isEmpty() ||
                    address == null || address.trim().isEmpty() ||
                    checkInStr == null || checkInStr.trim().isEmpty() ||
                    checkOutStr == null || checkOutStr.trim().isEmpty() ||
                    roomTypeStr == null) {
                    
                    request.getSession().setAttribute("errorMessage", "All fields are required. Please fill in all information.");
                    response.sendRedirect(request.getContextPath() + "/MainPages/add_reservation.jsp");
                    return;
                }

                Date checkIn = Date.valueOf(checkInStr);
                Date checkOut = Date.valueOf(checkOutStr);

                if (!checkOut.after(checkIn)) {
                    request.getSession().setAttribute("errorMessage", "Check-out date must be after check-in date.");
                    response.sendRedirect(request.getContextPath() + "/MainPages/add_reservation.jsp");
                    return;
                }

                String fullName = firstName.trim() + " " + lastName.trim();

                Guest guest = guestDAO.getGuestByEmail(email);
                int guestId;
                
                if (guest == null) {
                    guest = new Guest(fullName, address, phone, email);
                    guestId = guestDAO.addGuest(guest);
                } else {
                    guestId = guest.getGuestId();
                }

                double priceRate = Double.parseDouble(roomTypeStr);

                List<RoomType> roomTypes = roomTypeDAO.getAllRoomTypes();
                int roomTypeId = 1; 
                for (RoomType rt : roomTypes) {
                    if (Math.abs(rt.getPricePerNight() - priceRate) < 0.01) {
                        roomTypeId = rt.getTypeId();
                        break;
                    }
                }
                
                Reservation reservation = new Reservation();
                reservation.setGuestId(guestId);
                reservation.setRoomTypeId(roomTypeId);
                reservation.setCheckInDate(checkIn);
                reservation.setCheckOutDate(checkOut);
                reservation.setStatus("Confirmed");

                boolean success = reservationDAO.addReservation(reservation);

                if (success) {
                    request.getSession().setAttribute("successMessage", "Reservation added successfully!");
                    response.sendRedirect(request.getContextPath() + "/MainPages/add_reservation.jsp");
                } else {
                    request.getSession().setAttribute("errorMessage", "Failed to add reservation. Please try again.");
                    response.sendRedirect(request.getContextPath() + "/MainPages/add_reservation.jsp");
                }

            } catch (Exception e) {
                e.printStackTrace();
                request.getSession().setAttribute("errorMessage", "Error: " + e.getMessage());
                response.sendRedirect(request.getContextPath() + "/MainPages/add_reservation.jsp");
            }
        }
    }
}