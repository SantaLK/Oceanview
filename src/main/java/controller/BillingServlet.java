package controller;

import java.io.IOException;
import java.sql.Date; 
import java.util.List;
import java.util.concurrent.TimeUnit;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import daos.BillDAO;
import daos.ReservationDAO;
import daos.RoomTypeDAO;
import daos.GuestDAO;
import models.Bill;
import models.Reservation;
import models.RoomType;

@WebServlet("/BillingServlet")
public class BillingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private ReservationDAO reservationDAO;
    private RoomTypeDAO roomTypeDAO;
    private BillDAO billDAO;

    public void init() {
        reservationDAO = new ReservationDAO();
        roomTypeDAO = new RoomTypeDAO();
        billDAO = new BillDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String resIdStr = request.getParameter("resId");
        Date today = new Date(System.currentTimeMillis());
        
        // Stats for widgets
        int occupied = reservationDAO.getCurrentlyOccupiedRooms(today);
        double occupancyRate = (occupied / 45.0) * 100;
        double monthlyRevenue = billDAO.getMonthlyRevenue();
        
        request.setAttribute("occupancyRate", String.format("%.1f", occupancyRate));
        request.setAttribute("monthlyRevenue", monthlyRevenue);

        // Fetch these lists ALWAYS, so the tables at the bottom never disappear
        List<Bill> allBills = billDAO.getAllBills();
        List<Reservation> allReservations = reservationDAO.getAllReservations();
        request.setAttribute("allBills", allBills);
        request.setAttribute("allReservations", allReservations);

        if (resIdStr != null && !resIdStr.isEmpty()) {
            try {
                int reservationId = Integer.parseInt(resIdStr.replaceAll("\\D", "")); 

                // 1. Try to find existing Bill in the Database
                Bill bill = billDAO.getBillByReservationId(reservationId);
                
                Reservation res = null;
                for(Reservation r : allReservations) { 
                    if(r.getReservationId() == reservationId) {
                        res = r;
                        break;
                    }
                }

                if (res != null) {
                    // 2. If no bill exists in the DB yet, generate one AND SAVE IT
                    if (bill == null) {
                        bill = new Bill();
                        bill.setReservationId(res.getReservationId());
                        
                        long diffInMillies = Math.abs(res.getCheckOutDate().getTime() - res.getCheckInDate().getTime());
                        long diff = TimeUnit.DAYS.convert(diffInMillies, TimeUnit.MILLISECONDS);
                        bill.setTotalNights((int)diff);
                        
                        RoomType rt = roomTypeDAO.getRoomTypeById(res.getRoomTypeId());
                        if (rt != null) {
                            bill.setRoomCharge(rt.getPricePerNight() * bill.getTotalNights());
                        }
                        
                        bill.setTaxAmount(bill.getRoomCharge() * 0.12);
                        bill.setServiceCharge(50.00);
                        bill.setTotalAmount(bill.getRoomCharge() + bill.getTaxAmount() + bill.getServiceCharge());
                        bill.setPaymentStatus("Unpaid");
                        
                        // THE FIX: Save this newly generated bill to the database!
                        billDAO.createBill(bill);
                    }
                    
                    request.setAttribute("bill", bill);
                    request.setAttribute("reservation", res);
                } else {
                    request.setAttribute("error", "Reservation not found.");
                }
            } catch (NumberFormatException e) {
                 request.setAttribute("error", "Invalid Reservation ID format.");
            }
        }
        
        request.getRequestDispatcher("MainPages/billing.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if ("pay".equals(action)) {
            String resIdStr = request.getParameter("reservationId");
            if (resIdStr != null && !resIdStr.isEmpty()) {
                try {
                    int resId = Integer.parseInt(resIdStr);
                    
                    // Update the DB
                    billDAO.markBillAsPaid(resId);
                    
                    request.getSession().setAttribute("successMessage", "Bill paid successfully!");
                    
                    // Reload the page
                    response.sendRedirect(request.getContextPath() + "/BillingServlet?resId=" + resId);
                    return; 
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }
        }
        
        doGet(request, response);
    }
}