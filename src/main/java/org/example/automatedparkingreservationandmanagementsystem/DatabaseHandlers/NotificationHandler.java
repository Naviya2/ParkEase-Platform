package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import org.example.automatedparkingreservationandmanagementsystem.models.Notification;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;

public class NotificationHandler {
    public static boolean createNotification(Notification notification) {
        boolean created = false;
        String notificationId = notification.getNotificationId();
        String userId = notification.getUserId();
        String notificationType = notification.getNotificationType();
        String message = notification.getMessage();
        String notificationStatus = notification.getNotificationStatus();
        LocalDate date = notification.getDate();

        try(Connection conn = Database.getConnection()) {
            String createQuery = "INSERT INTO notification (notificationID, userID, message, date, type, status) VALUES(?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = conn.prepareStatement(createQuery);

            pst.setString(1, notificationId);
            pst.setString(2, userId);
            pst.setString(3, message);
            pst.setDate(4, Date.valueOf(date));
            pst.setString(5, notificationType);
            pst.setString(6, notificationStatus);

            pst.executeUpdate();
            created = true;

        } catch (SQLException e) {
            System.out.println("Error Occured while Creating Notification !\n Error : "+e.getMessage());
        }
        return created;
    }

    public static ArrayList<HashMap<String, String>> getAllNotifications(String userId) {
        ArrayList<HashMap<String, String>> allNotifications = new ArrayList<>();

        try(Connection conn = Database.getConnection()) {
            String getQuery = "SELECT * FROM notification WHERE userId = ?";
            PreparedStatement pst = conn.prepareStatement(getQuery);
            pst.setString(1, userId);

            ResultSet rs = pst.executeQuery();
            while(rs.next()) {
                HashMap<String, String> notificationDetails = new HashMap<>();
                notificationDetails.put("notificationId", rs.getString("notificationID"));
                notificationDetails.put("userId", rs.getString("userID"));
                notificationDetails.put("message", rs.getString("message"));
                notificationDetails.put("date", rs.getDate("date").toString());
                notificationDetails.put("type", rs.getString("type"));
                notificationDetails.put("status", rs.getString("status"));

                allNotifications.add(notificationDetails);
            }
        } catch(SQLException e) {
            System.out.println("Error occurred while loading reservations..\nError: "+e.getMessage());
        }

        return allNotifications;
    }
}
