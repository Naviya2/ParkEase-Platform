package org.example.automatedparkingreservationandmanagementsystem.models;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.UUID;

public class Payment {
    private String paymentId;
    private double amount;
    private String reservationId;
    private LocalDate date;
    private LocalTime time;

    public Payment() {}

    public Payment(double amount, LocalDate date, String reservationId, LocalTime time) {
        this.paymentId = generatePaymentId();
        this.amount = amount;
        this.date = date;
        this.reservationId = reservationId;
        this.time = time;
    }

    public String getPaymentId() {
        return paymentId;
    }

    public void setPaymentId(String paymentId) {
        this.paymentId = paymentId;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public String getReservationId() {
        return reservationId;
    }

    public void setReservationId(String reservationId) {
        this.reservationId = reservationId;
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
