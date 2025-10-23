package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.AdminUserManagementHandler;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.NotificationHandler;
import org.example.automatedparkingreservationandmanagementsystem.models.Notification;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name="AdminNotification", urlPatterns = "/admin/notifications")
public class AdminNotificationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        request.getRequestDispatcher("/AdminNotifications.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String modalMessage = "";
        switch (action) {
            case "create":
                String type = request.getParameter("notificationType");
                String message = request.getParameter("message");
                LocalDate date = LocalDate.now();
                String targetAudience = request.getParameter("targetAudience");

                if (targetAudience.equals("ALL")) {
                    Notification notification = new Notification("ALL", type, message, "unread", date);
                    boolean created = NotificationHandler.createNotification(notification);

                    if (created) {
                        modalMessage = "System Notification Created Successfully!";
                    } else {
                        modalMessage = "System Notification Creation Failed !";
                    }
                } else if (targetAudience.equals("SPECIFIC")) {
                    String userId = request.getParameter("specificUserId");
                    Notification notification = new Notification(userId, type, message, "unread", date);
                    boolean created = NotificationHandler.createNotification(notification);

                    if (created) {
                        modalMessage = "System Notification Created Successfully!";
                    } else {
                        modalMessage = "Notification Creation Failed !";
                    }
                }
                break;

            case "delete":
                String notificationId = request.getParameter("notificationId");
                boolean deleted = NotificationHandler.deleteNotification(notificationId);

                if (deleted) {
                    modalMessage = "System Notification Deleted Successfully!";
                } else {
                    modalMessage = "Notification Deletion Failed !";
                }
                break;
        }

        HttpSession session = request.getSession();
        session.setAttribute("modalMessage", modalMessage);
        reloadSession(request);
        response.sendRedirect(request.getContextPath() + "/admin/notifications");
    }

    private static void reloadSession(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String adminId = (String) session.getAttribute("adminId");
        String firstName = (String) session.getAttribute("firstName");
        String lastName = (String) session.getAttribute("lastName");

        request.setAttribute("firstName", firstName);
        request.setAttribute("lastName", lastName);
        request.setAttribute("adminId", adminId);

        //getting all the system notifications
        ArrayList<HashMap<String, String>> allSystemNotifications = NotificationHandler.getAllNotificationsForAdminPanel();
        request.setAttribute("allNotifications", allSystemNotifications);

        //getting users list for create system notification modal
        ArrayList<HashMap<String, String>> allUsers = AdminUserManagementHandler.getAllUsers(null);
        request.setAttribute("allUsers", allUsers);
    }
}
