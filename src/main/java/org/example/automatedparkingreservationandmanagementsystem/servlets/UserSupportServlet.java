package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.NotificationHandler;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.ReservationHandler;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.SupportTicketsHandler;
import org.example.automatedparkingreservationandmanagementsystem.models.Notification;
import org.example.automatedparkingreservationandmanagementsystem.models.SupportTicket;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "UserSupport", urlPatterns = "/user-support")
public class UserSupportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        request.getRequestDispatcher("/UserSupport.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String userId = (String) session.getAttribute("userId");
        String action = request.getParameter("ticketAction");

        if (action.equals("create")) {
            String description = request.getParameter("description");
            String issueType = request.getParameter("issueType");
            String relatedSlot = request.getParameter("relatedSlot");
            String priority = request.getParameter("priority");
            LocalDate date = LocalDate.now();


            SupportTicket ticket = new SupportTicket(userId, description, "OPEN", priority, issueType, relatedSlot, date);
            boolean createTicket = SupportTicketsHandler.createTicket(ticket);
            String ticketId = ticket.getTicketId();

            if (createTicket) {
                request.setAttribute("successMessage", "Ticket Created Successfully !\nWait for the Response from our team ...");
            } else {
                request.setAttribute("errorMessage", "Ticket Creation Failed !\nTry Again....");
            }

            //create notification
            String notificationMessage = "Support Ticket Created Successfully !! Our Team will respond to you within 48hours..\nTicket Id : "+ticketId;
            Notification notification = new Notification(userId, "Reservation", notificationMessage, "unread", date);
            NotificationHandler.createNotification(notification);

        } else if (action.equals("update")) {
            String ticketId = request.getParameter("ticketId");
            String description = request.getParameter("additionalInfo");

            boolean updated = SupportTicketsHandler.editTicket(ticketId, description);
            if (updated) {
                request.setAttribute("successMessage", "Ticket Updated Successfully !\nWait for the Response from our team ...");
            } else {
                request.setAttribute("errorMessage", "Ticket Update Failed !\nTry Again....");
            }

        } else if (action.equals("delete")) {
            String ticketId = request.getParameter("ticketId");
            boolean deleted = SupportTicketsHandler.deleteTicket(ticketId);
            if (deleted) {
                request.setAttribute("successMessage", "Ticket Deleted Successfully !");
            } else {
                request.setAttribute("errorMessage", "Ticket Deletion Failed !\nTry Again....");
            }
        }

        reloadSession(request);
        request.getRequestDispatcher("/UserSupport.jsp").forward(request, response);
    }

    public static void reloadSession(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String userId = (String) session.getAttribute("userId");

        //loading bookings to view slot ids in create support ticket section
        ArrayList<HashMap<String, String>> userReservations = ReservationHandler.getAllReservations(userId);
        request.setAttribute("userBookings", userReservations);

        //loading tickets
        ArrayList<HashMap<String, String>> ticketsList = SupportTicketsHandler.getCurrentUserTickets(userId);
        request.setAttribute("userTickets", ticketsList);

    }
}
