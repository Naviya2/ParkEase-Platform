package org.example.automatedparkingreservationandmanagementsystem.models;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.UUID;

public class Reservation {
    private String reservationId;
    private String reservationStatus;
    private double reservationCost;
    private LocalTime startTime;
    private LocalTime endTime;
    private LocalDate reservationDate;
    private ParkingSlot parkingSlot;

    public Reservation() {}

    public Reservation(String reservationStatus, double reservationCost, LocalTime startTime, LocalTime endTime, LocalDate reservationDate, ParkingSlot parkingSlot) {
        this.reservationId = generateReservationId();
        this.reservationStatus = reservationStatus;
        this.reservationCost = reservationCost;
        this.startTime = startTime;
        this.endTime = endTime;
        this.reservationDate = reservationDate;
        this.parkingSlot = parkingSlot;
    }

    public String getReservationId() {
        return reservationId;
    }

    public void setReservationId(String reservationId) {
        this.reservationId = reservationId;
    }

    public String getReservationStatus() {
        return reservationStatus;
    }

    public void setReservationStatus(String reservationStatus) {
        this.reservationStatus = reservationStatus;
    }

    public double getReservationCost() {
        return reservationCost;
    }

    public void setReservationCost(double reservationCost) {
        this.reservationCost = reservationCost;
    }

    public LocalTime getStartTime() {
        return startTime;
    }

    public void setStartTime(LocalTime startTime) {
        this.startTime = startTime;
    }

    public LocalTime getEndTime() {
        return endTime;
    }

    public void setEndTime(LocalTime endTime) {
        this.endTime = endTime;
    }

    public LocalDate getReservationDate() {
        return reservationDate;
    }

    public void setReservationDate(LocalDate reservationDate) {
        this.reservationDate = reservationDate;
    }

    public ParkingSlot getParkingSlot() {
        return parkingSlot;
    }

    public void setParkingSlot(ParkingSlot parkingSlot) {
        this.parkingSlot = parkingSlot;
    }

    public String generateReservationId() {
        return "RSV-"+ UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }
}
