package org.example.automatedparkingreservationandmanagementsystem.models;

import java.time.LocalDate;
import java.util.UUID;

public class SupportTicket {
    private String ticketId;
    private String createdUser;
    private String description;
    private String status;
    private String priority;
    private LocalDate date;

    public SupportTicket() {
    }

    public SupportTicket(String createdUser, String description, String status,String priority, LocalDate date) {
        this.ticketId = generateTicketId();
        this.createdUser = createdUser;
        this.description = description;
        this.status = status;
        this.priority = priority;
        this.date = date;
    }

    public String getTicketId() {
        return ticketId;
    }

    public void setTicketId(String ticketId) {
        this.ticketId = ticketId;
    }

    public String getCreatedUser() {
        return createdUser;
    }

    public void setCreatedUser(String createdUser) {
        this.createdUser = createdUser;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getPriority() {
        return priority;
    }

    public void setPriority(String priority) {
        this.priority = priority;
    }

    public LocalDate getDate() {
        return date;
    }

    public void setDate(LocalDate date) {
        this.date = date;
    }

    public String generateTicketId() {
        return "Ticket - "+ UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }
}
