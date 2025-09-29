package org.example.automatedparkingreservationandmanagementsystem.models;

import java.io.InputStream;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.UUID;

public class Payment {
    private String paymentId;
    private String userId;
    private double amount;
    private InputStream receipt;
    private String receiptMimeType;
    private String reservationId;
    private String status;
    private LocalDate date;
    private LocalTime time;

    public Payment() {}

    public Payment(String userId, double amount, InputStream receipt, String receiptMimeType, LocalDate date, String reservationId, String status, LocalTime time) {
        this.paymentId = generatePaymentId();
        this.userId = userId;
        this.amount = amount;
        this.receipt = receipt;
        this.receiptMimeType = receiptMimeType;
        this.date = date;
        this.reservationId = reservationId;
        this.status = status;
        this.time = time;
    }

    public String getPaymentId() {
        return paymentId;
    }

    public void setPaymentId(String paymentId) {
        this.paymentId = paymentId;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public InputStream getReceipt() {
        return receipt;
    }

    public void setReceipt(InputStream receipt) {
        this.receipt = receipt;
    }

    public String getReceiptMimeType() {
        return receiptMimeType;
    }

    public void setReceiptMimeType(String receiptMimeType) {
        this.receiptMimeType = receiptMimeType;
    }

    public String getReservationId() {
        return reservationId;
    }

    public void setReservationId(String reservationId) {
        this.reservationId = reservationId;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public LocalDate getDate() {
        return date;
    }

    public void setDate(LocalDate date) {
        this.date = date;
    }

    public LocalTime getTime() {
        return time;
    }

    public void setTime(LocalTime time) {
        this.time = time;
    }

    public String generatePaymentId() {
        return "Payment - "+ UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }
}
