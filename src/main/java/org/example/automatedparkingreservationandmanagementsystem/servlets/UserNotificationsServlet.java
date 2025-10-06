package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.NotificationHandler;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "UserNotifications", urlPatterns = "/user-notifications")
public class UserNotificationsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        request.getRequestDispatcher("/UserNotifications.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action.equals("markread")) {
            String notificationId = request.getParameter("notificationId");
            String status = "read";
            boolean updated = NotificationHandler.editStatus(notificationId, status);

            if (updated) {
                request.setAttribute("successMessage", "Successfully Updated..");
            } else {
                request.setAttribute("errorMessage", "Status Not Updated !");
            }

        } else if (action.equals("delete")) {
            String notificationId = request.getParameter("notificationId");
            boolean deleted = NotificationHandler.deleteNotification(notificationId);

            if (deleted) {
                request.setAttribute("successMessage", "Successfully Deleted..");
            } else {
                request.setAttribute("errorMessage", "Deletion Failed !");
            }
        }

        reloadSession(request);
        request.getRequestDispatcher("/UserNotifications.jsp").forward(request, response);

    }

    public static void reloadSession(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String userId = (String) session.getAttribute("userId");
        ArrayList<HashMap<String, String>> allNotifications = NotificationHandler.getAllNotifications(userId);

        request.setAttribute("notifications", allNotifications);
    }
}
