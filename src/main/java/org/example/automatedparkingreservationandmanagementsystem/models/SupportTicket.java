package org.example.automatedparkingreservationandmanagementsystem.models;

import java.time.LocalDate;
import java.util.UUID;

public class SupportTicket {
    private String ticketId;
    private String createdUser;
    private String description;
    private String status;
    private String priority;
    private String issueType;
    private String relatedSlotId;
    private LocalDate date;

    public SupportTicket() {
    }

    public SupportTicket(String createdUser, String description, String status,String priority, String issueType, String relatedSlotId, LocalDate date) {
        this.ticketId = generateTicketId();
        this.createdUser = createdUser;
        this.description = description;
        this.status = status;
        this.priority = priority;
        this.issueType = issueType;
        this.relatedSlotId = relatedSlotId;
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

    public String getIssueType() {
        return issueType;
    }

    public void setIssueType(String issueType) {
        this.issueType = issueType;
    }

    public String getRelatedSlotId() {
        return relatedSlotId;
    }

    public void setRelatedSlotId(String relatedSlotId) {
        this.relatedSlotId = relatedSlotId;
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
