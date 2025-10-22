package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.NotificationHandler;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.SupportTicketsHandler;
import org.example.automatedparkingreservationandmanagementsystem.models.Notification;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name="AdminSupport", urlPatterns = "/admin/support")
public class AdminSupportServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        request.getRequestDispatcher("/AdminSupport.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("ticketAction");
        String modalMessage = "";

        switch (action) {
            case "reply":
                String ticketId = request.getParameter("ticketId");
                String reply = request.getParameter("replyMessage");
                String status = request.getParameter("newStatus");
                String userId = request.getParameter("userId");

                boolean replied = SupportTicketsHandler.replyToTicket(ticketId, reply, status);

                if (replied) {
                    modalMessage = "Reply Sent !";

                    //Create Notification
                    String message = "Our support team replied to you for the Ticket ID = "+ticketId+"\nPlease go to support ticket tab to view the response..";
                    LocalDate date = LocalDate.now();
                    Notification newNotification = new Notification(userId, "Response for Support Ticket", message, "unread", date);
                    NotificationHandler.createNotification(newNotification);

                } else {
                    modalMessage = "Reply Not Sent !";
                }
                break;

            case "delete":
                String ticketIdD = request.getParameter("ticketId");
                boolean deleted = SupportTicketsHandler.deleteTicket(ticketIdD);

                if (deleted) {
                    modalMessage = "Ticket Deleted Successfully !";
                } else {
                    modalMessage = "Ticket Delete Failed !";
                }
                break;

        }
        reloadSession(request);
        request.setAttribute("modalMessage", modalMessage);
        request.getRequestDispatcher("/AdminSupport.jsp").forward(request, response);
        //response.sendRedirect(request.getContextPath() + "/admin/support");
    }

    private static void reloadSession(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String adminId = (String) session.getAttribute("adminId");
        String firstName = (String) session.getAttribute("firstName");
        String lastName = (String) session.getAttribute("lastName");

        request.setAttribute("firstName", firstName);
        request.setAttribute("lastName", lastName);
        request.setAttribute("adminId", adminId);

        String filter = request.getParameter("ticketsFilter");
        if (filter == null || filter.isEmpty()) {
           filter = null;
        }
        ArrayList<HashMap<String, String>> allTickets = SupportTicketsHandler.getAllTickets(filter);
        request.setAttribute("allTickets", allTickets);

        HashMap<String, Integer> stats = SupportTicketsHandler.getStats();
        request.setAttribute("openTicketsCount", stats.get("OPEN"));
        request.setAttribute("pendingTicketsCount", stats.get("PENDING"));
        request.setAttribute("resolvedTicketsCount", stats.get("RESOLVED"));
        request.setAttribute("closedTicketsCount", stats.get("CLOSED"));
    }
}
