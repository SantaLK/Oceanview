package controller;

import java.io.IOException;
import java.sql.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import daos.BillDAO;
import daos.ReservationDAO;

@WebServlet("/ReportServlet")
public class ReportServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private ReservationDAO reservationDAO;
    private BillDAO billDAO;

    public void init() {
        reservationDAO = new ReservationDAO();
        billDAO = new BillDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Date today = new Date(System.currentTimeMillis());

        // 1. Get Headline Stats
        double totalRevenue = billDAO.getTotalRevenue(); 
        double monthlyRevenue = billDAO.getMonthlyRevenue();
        int occupied = reservationDAO.getCurrentlyOccupiedRooms(today);
        double occupancyRate = (occupied / 45.0) * 100;

        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("monthlyRevenue", monthlyRevenue);
        request.setAttribute("occupancyRate", String.format("%.1f", occupancyRate));
        request.setAttribute("guestSatisfaction", 4.8); // Still static as no feedback system in DB yet

        request.getRequestDispatcher("MainPages/reports.jsp").forward(request, response);
    }
}
