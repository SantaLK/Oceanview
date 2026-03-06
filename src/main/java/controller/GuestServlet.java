package controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import daos.GuestDAO;
import models.Guest;

@WebServlet("/GuestServlet")
public class GuestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private GuestDAO guestDAO;
    private daos.ReservationDAO reservationDAO;

    public void init() {
        guestDAO = new GuestDAO();
        reservationDAO = new daos.ReservationDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if (action == null) {
            listGuests(request, response);
        } else {
            switch (action) {
                case "edit":
                    showEditForm(request, response);
                    break;
                case "view":
                    viewGuestDetails(request, response);
                    break;
                case "delete":
                    deleteGuest(request, response);
                    break;
                default:
                    listGuests(request, response);
                    break;
            }
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("update".equals(action)) {
            updateGuest(request, response);
        } else {
            doGet(request, response);
        }
    }

    private void listGuests(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Guest> guests = guestDAO.getAllGuests();
        
        // Fetch statistics
        int totalGuests = guestDAO.getTotalGuestsCount();
        int newGuestsThisMonth = guestDAO.getNewGuestsThisMonthCount();
        int vipGuests = guestDAO.getVIPGuestsCount();
        
        request.setAttribute("guests", guests);
        request.setAttribute("totalGuests", totalGuests);
        request.setAttribute("newGuestsThisMonth", newGuestsThisMonth);
        request.setAttribute("vipGuests", vipGuests);
        
        request.getRequestDispatcher("MainPages/guest_records.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Guest existingGuest = guestDAO.getGuestById(id);
        request.setAttribute("guest", existingGuest);
        request.getRequestDispatcher("MainPages/edit_guest.jsp").forward(request, response);
    }

    private void viewGuestDetails(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Guest guest = guestDAO.getGuestById(id);
        List<models.Reservation> reservations = reservationDAO.getReservationsByGuestId(id);
        
        request.setAttribute("guest", guest);
        request.setAttribute("reservations", reservations);
        request.getRequestDispatcher("MainPages/guest_details.jsp").forward(request, response);
    }

    private void deleteGuest(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        guestDAO.deleteGuest(id);
        request.getSession().setAttribute("successMessage", "Guest record deleted successfully.");
        response.sendRedirect(request.getContextPath() + "/GuestServlet");
    }

    private void updateGuest(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        if (fullName == null || fullName.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty() ||
            address == null || address.trim().isEmpty()) {
            
            request.getSession().setAttribute("errorMessage", "All guest fields are required.");
            response.sendRedirect(request.getContextPath() + "/GuestServlet?action=edit&id=" + id);
            return;
        }

        Guest guest = new Guest();
        guest.setGuestId(id);
        guest.setFullName(fullName);
        guest.setEmail(email);
        guest.setContactNumber(phone);
        guest.setAddress(address);

        guestDAO.updateGuest(guest);
        request.getSession().setAttribute("successMessage", "Guest details updated successfully!");
        response.sendRedirect(request.getContextPath() + "/GuestServlet");
    }
}
