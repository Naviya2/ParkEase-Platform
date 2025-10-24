package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.AdminUserManagementHandler;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.ParkingSlotHandler;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.ReservationHandler;
import org.example.automatedparkingreservationandmanagementsystem.models.ParkingSlot;
import org.example.automatedparkingreservationandmanagementsystem.models.Reservation;

import java.io.IOException;
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "AdminReservations", urlPatterns = "/admin/reservations")
public class AdminReservationsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        request.getRequestDispatcher("/AdminReservations.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String modalMessage = "";

        if (action.equals("create")) {
            String userId = request.getParameter("userId");
            String slotId = request.getParameter("slotId");
            String startTime = request.getParameter("startTime");
            String endTime = request.getParameter("endTime");
            String vehicleNumber = request.getParameter("vehicleNumber");
            String reservationStatus = request.getParameter("reservationStatus");
            LocalDate date = LocalDate.now();
            String slotLocation = request.getParameter("slotLocation");
            String slotRate = request.getParameter("slotRate");
            String vehicleType = request.getParameter("vehicleType");

            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("HH:mm");
            LocalTime stTime = LocalTime.parse(startTime, formatter);
            LocalTime enTime = LocalTime.parse(endTime, formatter);
            Duration duration = Duration.between(stTime, enTime);
            long hours = duration.toHours();
            long minutes = duration.toMinutes() % 60;

            double rate = Double.parseDouble(slotRate);
            double totalCostx = (rate * hours) + ((rate / 60.0) * minutes);
            double totalCost = Math.round(totalCostx * 100.0) / 100.0;

            ParkingSlot slot = new ParkingSlot(slotId, vehicleType, "AVAILABLE", slotLocation, rate);
            Reservation reservation = new Reservation(userId, reservationStatus, totalCost, stTime, enTime, vehicleNumber,date, slot);
            boolean added = ReservationHandler.createReservation(reservation);

            if (added) {
                modalMessage = "Reservation added successfully !!";
            } else {
                modalMessage = "Adding a new reservation process failed!!";
            }

            reloadSession(request);
            request.setAttribute("modalMessage", modalMessage);
            request.getRequestDispatcher("/AdminReservations.jsp").forward(request, response);

        } else if (action.equals("edit")) {
            String reservationId = request.getParameter("reservationId");
            String newStatus = request.getParameter("newReservationStatus");
            boolean edited = ReservationHandler.editReservationStatus(reservationId, newStatus);

            if (edited) {
                modalMessage = "Reservation status changed successfully !";
            } else {
                modalMessage = "Reservation status not changed !";
            }

            reloadSession(request);
            request.setAttribute("modalMessage", modalMessage);
            request.getRequestDispatcher("/AdminReservations.jsp").forward(request, response);

        } else if (action.equals("delete")) {
            String reservationId = request.getParameter("reservationId");
            String slotId = request.getParameter("slotID");
            boolean deleted = ReservationHandler.deleteReservation(reservationId, slotId);

            if (deleted) {
                modalMessage = "Reservation deleted successfully!";
            } else {
                modalMessage = "Reservation deletion Failed!";
            }

            reloadSession(request);
            request.setAttribute("modalMessage", modalMessage);
            request.getRequestDispatcher("/AdminReservations.jsp").forward(request, response);
        }
    }

    public static void reloadSession(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String adminId = (String) session.getAttribute("adminId");
        String firstName = (String) session.getAttribute("firstName");
        String lastName = (String) session.getAttribute("lastName");

        request.setAttribute("firstName", firstName);
        request.setAttribute("lastName", lastName);
        request.setAttribute("adminId", adminId);

        String search = request.getParameter("search");
        String filter = request.getParameter("filter");
        ArrayList<HashMap<String, String>> allReservations = ReservationHandler.getAllReservationsForAdminPanel(search, filter);
        ArrayList<HashMap<String, String>> allUsers = AdminUserManagementHandler.getAllUsers(null);
        ArrayList<HashMap<String, String>> allAvailableSlots = ParkingSlotHandler.getAllParkingSlots("status", null, "AVAILABLE");

        request.setAttribute("allReservations", allReservations);
        request.setAttribute("allUsers", allUsers);
        request.setAttribute("availableSlots", allAvailableSlots);
    }
}
