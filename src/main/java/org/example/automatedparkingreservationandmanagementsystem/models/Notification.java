package org.example.automatedparkingreservationandmanagementsystem.models;

import java.time.LocalDate;
import java.util.UUID;

public class Notification {
    private String notificationId;
    private String userId;
    private String notificationType;
    private String message;
    private String notificationStatus;
    private LocalDate date;

    public Notification() {}

    public Notification(String userId, String notificationType, String message, String notificationStatus, LocalDate date) {
        this.notificationId = generateNotificationId();
        this.userId = userId;
        this.notificationType = notificationType;
        this.message = message;
        this.notificationStatus = notificationStatus;
        this.date = date;
    }

    public String getNotificationId() {
        return notificationId;
    }

    public void setNotificationId(String notificationId) {
        this.notificationId = notificationId;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getNotificationType() {
        return notificationType;
    }

    public void setNotificationType(String notificationType) {
        this.notificationType = notificationType;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public String getNotificationStatus() {
        return notificationStatus;
    }

    public void setNotificationStatus(String notificationStatus) {
        this.notificationStatus = notificationStatus;
    }

    public LocalDate getDate() {
        return date;
    }

    public void setDate(LocalDate date) {
        this.date = date;
    }

    public String generateNotificationId() {
        return "Notify - "+ UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }

}
