package daos;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import Utils.DBConnection;
import models.Bill;

public class BillDAO {

    public Bill getBillByReservationId(int reservationId) {
        String sql = "SELECT * FROM bills WHERE reservation_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, reservationId);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                Bill bill = new Bill();
                bill.setBillId(rs.getInt("bill_id"));
                bill.setReservationId(rs.getInt("reservation_id"));
                bill.setTotalNights(rs.getInt("total_nights"));
                bill.setRoomCharge(rs.getDouble("room_charge"));
                bill.setTaxAmount(rs.getDouble("tax_amount"));
                bill.setServiceCharge(rs.getDouble("service_charge"));
                bill.setTotalAmount(rs.getDouble("total_amount"));
                bill.setPaymentStatus(rs.getString("payment_status"));
                bill.setPaymentDate(rs.getTimestamp("payment_date"));
                return bill;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // A simpler way to get total revenue without a specialized ReportDAO for now
    public double getTotalRevenue() {
        String sql = "SELECT SUM(total_amount) FROM bills WHERE payment_status = 'Paid'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
             
             if(rs.next()) return rs.getDouble(1);
             
        } catch(SQLException e) { e.printStackTrace(); }
        return 0.0;
    }

    public List<Bill> getAllBills() {
        List<Bill> bills = new ArrayList<>();
        String sql = "SELECT * FROM bills ORDER BY payment_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {
                Bill bill = new Bill();
                bill.setBillId(rs.getInt("bill_id"));
                bill.setReservationId(rs.getInt("reservation_id"));
                bill.setTotalNights(rs.getInt("total_nights"));
                bill.setRoomCharge(rs.getDouble("room_charge"));
                bill.setTaxAmount(rs.getDouble("tax_amount"));
                bill.setServiceCharge(rs.getDouble("service_charge"));
                bill.setTotalAmount(rs.getDouble("total_amount"));
                bill.setPaymentStatus(rs.getString("payment_status"));
                bill.setPaymentDate(rs.getTimestamp("payment_date"));
                bills.add(bill);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bills;
    }

    public double getMonthlyRevenue() {
        String sql = "SELECT SUM(total_amount) FROM bills WHERE payment_status = 'Paid' AND MONTH(payment_date) = MONTH(CURRENT_DATE()) AND YEAR(payment_date) = YEAR(CURRENT_DATE())";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
             
             if(rs.next()) return rs.getDouble(1);
             
        } catch(SQLException e) { e.printStackTrace(); }
        return 0.0;
    }

    // Updates the database to mark a bill as Paid and records the current timestamp
    public boolean markBillAsPaid(int reservationId) {
        String sql = "UPDATE bills SET payment_status = 'Paid', payment_date = CURRENT_TIMESTAMP WHERE reservation_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
             
            pstmt.setInt(1, reservationId);
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch(SQLException e) { 
            e.printStackTrace(); 
        }
        return false;
    }

    // Saves a newly generated bill into the database
    public boolean createBill(Bill bill) {
        String sql = "INSERT INTO bills (reservation_id, total_nights, room_charge, tax_amount, service_charge, total_amount, payment_status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, bill.getReservationId());
            pstmt.setInt(2, bill.getTotalNights());
            pstmt.setDouble(3, bill.getRoomCharge());
            pstmt.setDouble(4, bill.getTaxAmount());
            pstmt.setDouble(5, bill.getServiceCharge());
            pstmt.setDouble(6, bill.getTotalAmount());
            pstmt.setString(7, bill.getPaymentStatus());

            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // NEW METHOD: Updates an existing bill with new calculated amounts when dates change
    public boolean updateBillAmounts(int billId, int totalNights, double roomCharge, double taxAmount, double serviceCharge, double totalAmount) {
        String sql = "UPDATE bills SET total_nights = ?, room_charge = ?, tax_amount = ?, service_charge = ?, total_amount = ? WHERE bill_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
             
            pstmt.setInt(1, totalNights);
            pstmt.setDouble(2, roomCharge);
            pstmt.setDouble(3, taxAmount);
            pstmt.setDouble(4, serviceCharge);
            pstmt.setDouble(5, totalAmount);
            pstmt.setInt(6, billId);
            
            return pstmt.executeUpdate() > 0;
        } catch(SQLException e) { 
            e.printStackTrace(); 
        }
        return false;
    }
}