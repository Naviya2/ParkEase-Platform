package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.ParkingSlotHandler;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.ReservationHandler;

import java.io.IOException;
import java.time.Duration;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "UserReservations", urlPatterns = "/user-reservations")
public class UserReservationsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        request.getRequestDispatcher("/UserReservations.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("reservationActionType");

        if (action.equals("delete")) {
            String reservationId = request.getParameter("deleteReservationID");
            String slotId = request.getParameter("slotID");
            boolean deleted = ReservationHandler.deleteReservation(reservationId, slotId);

            if (deleted) {
                request.setAttribute("successMessage", "Reservation deleted successfully ..");
            } else {
                request.setAttribute("errorMessage", "Reservation deletion failed !!");
            }

            reloadSession(request);
            request.getRequestDispatcher("/UserReservations.jsp").forward(request, response);

        } else if (action.equals("update")) {
            String reservationId = request.getParameter("editReservationId");
            String slotId = request.getParameter("slotId");
            String slotRate = request.getParameter("slotRate");
            String startTime = request.getParameter("startTime");
            String endTime = request.getParameter("endTime");

            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("HH:mm");
            LocalTime stTime = LocalTime.parse(startTime, formatter);
            LocalTime enTime = LocalTime.parse(endTime, formatter);
            Duration duration = Duration.between(stTime, enTime);
            long hours = duration.toHours();
            long minutes = duration.toMinutes() % 60;

            double rate = Double.parseDouble(slotRate);
            double updatedCost = (rate * hours) + ((rate / 60.0) * minutes);

            boolean updated = ReservationHandler.editReservationDetails(reservationId, slotId,stTime,enTime, updatedCost);
            if (updated) {
                request.setAttribute("successMessage", "Reservation details updated successfully ..");
            } else {
                request.setAttribute("errorMessage", "Reservation details update failed !!");
            }

            reloadSession(request);
            request.getRequestDispatcher("/UserReservations.jsp").forward(request, response);
        }
    }

    public static void reloadSession(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String userId = (String) session.getAttribute("userId");
        if (userId == null) {
            System.out.println("User ID is null");
        }

        ArrayList<HashMap<String, String>> allReservations = ReservationHandler.getAllReservations(userId);
        ArrayList<HashMap<String, String>> allAvailableSlots = ParkingSlotHandler.getAllParkingSlots("status", null, "AVAILABLE");
        request.setAttribute("userBookings", allReservations);
        request.setAttribute("availableSlots", allAvailableSlots);
    }
}
