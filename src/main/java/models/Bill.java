package models;

import java.sql.Timestamp;

public class Bill {
    private int billId;
    private int reservationId;
    private int totalNights;
    private double roomCharge;
    private double taxAmount;
    private double serviceCharge;
    private double totalAmount;
    private String paymentStatus;
    private Timestamp paymentDate;

    public Bill() {}

    public Bill(int reservationId, int totalNights, double roomCharge, double taxAmount, double serviceCharge, double totalAmount, String paymentStatus) {
        this.reservationId = reservationId;
        this.totalNights = totalNights;
        this.roomCharge = roomCharge;
        this.taxAmount = taxAmount;
        this.serviceCharge = serviceCharge;
        this.totalAmount = totalAmount;
        this.paymentStatus = paymentStatus;
    }

    public int getBillId() { return billId; }
    public void setBillId(int billId) { this.billId = billId; }

    public int getReservationId() { return reservationId; }
    public void setReservationId(int reservationId) { this.reservationId = reservationId; }

    public int getTotalNights() { return totalNights; }
    public void setTotalNights(int totalNights) { this.totalNights = totalNights; }

    public double getRoomCharge() { return roomCharge; }
    public void setRoomCharge(double roomCharge) { this.roomCharge = roomCharge; }

    public double getTaxAmount() { return taxAmount; }
    public void setTaxAmount(double taxAmount) { this.taxAmount = taxAmount; }

    public double getServiceCharge() { return serviceCharge; }
    public void setServiceCharge(double serviceCharge) { this.serviceCharge = serviceCharge; }

    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }

    public String getPaymentStatus() { return paymentStatus; }
    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }

    public Timestamp getPaymentDate() { return paymentDate; }
    public void setPaymentDate(Timestamp paymentDate) { this.paymentDate = paymentDate; }
}
