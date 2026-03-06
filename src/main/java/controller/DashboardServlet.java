package controller;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import daos.BillDAO;
import daos.ReservationDAO;
import models.Reservation;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private ReservationDAO reservationDAO;
    private BillDAO billDAO;

    public void init() {
        reservationDAO = new ReservationDAO();
        billDAO = new BillDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Date today = new Date(System.currentTimeMillis());

        // 1. Fetch Stats
        int checkIns = reservationDAO.getTotalCheckIns(today);
        int checkOuts = reservationDAO.getTotalCheckOuts(today);
        double totalRevenue = billDAO.getTotalRevenue();
        
        // Mocking available rooms as we don't have a Rooms table yet
        // In a real app, this would be TotalRooms - ActiveReservations
        int availableRooms = 45 - checkIns; 

        // 2. Fetch Recent Reservations
        List<Reservation> recentReservations = reservationDAO.getAllReservations();
        // Limit to top 5 for dashboard
        if (recentReservations.size() > 5) {
            recentReservations = recentReservations.subList(0, 5);
        }

        // 3. Set Attributes
        request.setAttribute("checkIns", checkIns);
        request.setAttribute("checkOuts", checkOuts);
        request.setAttribute("availableRooms", availableRooms);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("recentReservations", recentReservations);

        // 4. Forward to JSP
        request.getRequestDispatcher("MainPages/dashboard.jsp").forward(request, response);
    }
}
