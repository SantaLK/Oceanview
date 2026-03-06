package daos;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import Utils.DBConnection;
import models.Reservation;

public class ReservationDAO {

    public boolean addReservation(Reservation reservation) {
        String sql = "INSERT INTO reservations (guest_id, room_type_id, check_in_date, check_out_date, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, reservation.getGuestId());
            pstmt.setInt(2, reservation.getRoomTypeId());
            pstmt.setDate(3, reservation.getCheckInDate());
            pstmt.setDate(4, reservation.getCheckOutDate());
            pstmt.setString(5, reservation.getStatus());

            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Reservation> getAllReservations() {
        List<Reservation> reservations = new ArrayList<>();
        // Join with guests and room_types to get readable names
        String sql = "SELECT r.*, g.full_name, rt.type_name " +
                     "FROM reservations r " +
                     "JOIN guests g ON r.guest_id = g.guest_id " +
                     "JOIN room_types rt ON r.room_type_id = rt.type_id " +
                     "ORDER BY r.booking_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {
                Reservation res = new Reservation();
                res.setReservationId(rs.getInt("reservation_id"));
                res.setGuestId(rs.getInt("guest_id"));
                res.setRoomTypeId(rs.getInt("room_type_id"));
                res.setCheckInDate(rs.getDate("check_in_date"));
                res.setCheckOutDate(rs.getDate("check_out_date"));
                res.setStatus(rs.getString("status"));
                res.setBookingDate(rs.getTimestamp("booking_date"));
                
                // Set joined fields
                res.setGuestName(rs.getString("full_name"));
                res.setRoomTypeName(rs.getString("type_name"));
                
                reservations.add(res);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reservations;
    }
    
    public int getTotalCheckIns(Date today) {
        String sql = "SELECT COUNT(*) FROM reservations WHERE check_in_date = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
             pstmt.setDate(1, today);
             ResultSet rs = pstmt.executeQuery();
             if(rs.next()) return rs.getInt(1);
        } catch(SQLException e) { e.printStackTrace(); }
        return 0;
    }
    
    public int getTotalCheckOuts(Date today) {
        String sql = "SELECT COUNT(*) FROM reservations WHERE check_out_date = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
             pstmt.setDate(1, today);
             ResultSet rs = pstmt.executeQuery();
             if(rs.next()) return rs.getInt(1);
        } catch(SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public List<Reservation> getReservationsByGuestId(int guestId) {
        List<Reservation> reservations = new ArrayList<>();
        String sql = "SELECT r.*, g.full_name, rt.type_name " +
                     "FROM reservations r " +
                     "JOIN guests g ON r.guest_id = g.guest_id " +
                     "JOIN room_types rt ON r.room_type_id = rt.type_id " +
                     "WHERE r.guest_id = ? " +
                     "ORDER BY r.booking_date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
             
            pstmt.setInt(1, guestId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Reservation res = new Reservation();
                    res.setReservationId(rs.getInt("reservation_id"));
                    res.setGuestId(rs.getInt("guest_id"));
                    res.setRoomTypeId(rs.getInt("room_type_id"));
                    res.setCheckInDate(rs.getDate("check_in_date"));
                    res.setCheckOutDate(rs.getDate("check_out_date"));
                    res.setStatus(rs.getString("status"));
                    res.setBookingDate(rs.getTimestamp("booking_date"));
                    
                    // Set joined fields
                    res.setGuestName(rs.getString("full_name"));
                    res.setRoomTypeName(rs.getString("type_name"));
                    
                    reservations.add(res);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reservations;
    }

    public int getCurrentlyOccupiedRooms(Date date) {
        String sql = "SELECT COUNT(*) FROM reservations WHERE check_in_date <= ? AND check_out_date > ? AND status != 'Cancelled'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
             pstmt.setDate(1, date);
             pstmt.setDate(2, date);
             ResultSet rs = pstmt.executeQuery();
             if(rs.next()) return rs.getInt(1);
        } catch(SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // --- NEW METHODS FOR CHECK IN/OUT & EDITING ---

    // Fetches a single reservation by its ID (Needed for the Edit page)
    public Reservation getReservationById(int id) {
        String sql = "SELECT r.*, g.full_name, rt.type_name " +
                     "FROM reservations r " +
                     "JOIN guests g ON r.guest_id = g.guest_id " +
                     "JOIN room_types rt ON r.room_type_id = rt.type_id " +
                     "WHERE r.reservation_id = ?";
                     
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
             
            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Reservation res = new Reservation();
                    res.setReservationId(rs.getInt("reservation_id"));
                    res.setGuestId(rs.getInt("guest_id"));
                    res.setRoomTypeId(rs.getInt("room_type_id"));
                    res.setCheckInDate(rs.getDate("check_in_date"));
                    res.setCheckOutDate(rs.getDate("check_out_date"));
                    res.setStatus(rs.getString("status"));
                    res.setBookingDate(rs.getTimestamp("booking_date"));
                    res.setGuestName(rs.getString("full_name"));
                    res.setRoomTypeName(rs.getString("type_name"));
                    return res;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Updates the status of a reservation (Check In / Check Out)
    public boolean updateReservationStatus(int reservationId, String status) {
        String sql = "UPDATE reservations SET status = ? WHERE reservation_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            pstmt.setInt(2, reservationId);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // ---> FIXED: Updates the room type, check-in, and check-out dates of an existing reservation
    public boolean updateReservationDetails(int reservationId, int roomTypeId, Date checkIn, Date checkOut) {
        String sql = "UPDATE reservations SET room_type_id = ?, check_in_date = ?, check_out_date = ? WHERE reservation_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
             
            pstmt.setInt(1, roomTypeId);
            pstmt.setDate(2, checkIn);
            pstmt.setDate(3, checkOut);
            pstmt.setInt(4, reservationId);
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}