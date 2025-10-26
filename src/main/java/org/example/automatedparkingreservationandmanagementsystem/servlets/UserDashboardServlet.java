package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.NotificationHandler;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.ParkingSlotHandler;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.PaymentHandler;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.ReservationHandler;
import org.example.automatedparkingreservationandmanagementsystem.models.Notification;
import org.example.automatedparkingreservationandmanagementsystem.models.ParkingSlot;
import org.example.automatedparkingreservationandmanagementsystem.models.Payment;
import org.example.automatedparkingreservationandmanagementsystem.models.Reservation;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Blob;
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;

@MultipartConfig
@WebServlet(name = "UserDashboard", urlPatterns = "/user-dashboard")
public class UserDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        getServletContext().getRequestDispatcher("/UserDashboard.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String reservationAction = request.getParameter("reservationActionType");
        String modalMessage = "";

        if (reservationAction.equals("create")) {
            String slotId = request.getParameter("slotIdDisplay");
            String userId = request.getParameter("reservedUserId");
            String slotStatus = request.getParameter("reservationSlotStatus");
            String slotLocation = request.getParameter("reservationSlotLocation");
            String slotRate = request.getParameter("slotRate");
            String vehicleType = request.getParameter("slotType");
            String startTime = request.getParameter("startTime");
            String endTime = request.getParameter("endTime");
            String vehicleNumber = request.getParameter("vehicleNumber");

            double rate = Double.parseDouble(slotRate);

            if (startTime == null && endTime == null) {
                modalMessage = "Error! Start Time and End Time are null !";
                return;
            }

            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("HH:mm");
            LocalTime stTime = LocalTime.parse(startTime, formatter);
            LocalTime enTime = LocalTime.parse(endTime, formatter);
            Duration duration = Duration.between(stTime, enTime);
            long hours = duration.toHours();
            long minutes = duration.toMinutes() % 60;

            double totalCostx = (rate * hours) + ((rate / 60.0) * minutes);
            double totalCost = Math.round(totalCostx * 100.0) / 100.0;

            request.setAttribute("calculatedCost", totalCost);

            LocalDate date = LocalDate.now();

            if (!vehicleNumber.matches("[A-Za-z0-9- ]+")) {
                modalMessage = "Error ! Vehicle number can only contain letters, numbers, and hyphen (-).";
                HttpSession session = request.getSession();
                session.setAttribute("modalMessage", modalMessage);
                reloadSession(request);
                response.sendRedirect(request.getContextPath() + "/user-dashboard");
                return;
            }

            ParkingSlot slot = new ParkingSlot(slotId, vehicleType, slotStatus, slotLocation, rate);
            Reservation reservation = new Reservation(userId,"On Payment Verification", totalCost, stTime, enTime, vehicleNumber, date, slot);
            boolean reservationStatus = ReservationHandler.createReservation(reservation);

            //Payment Handling
            String reservationId = reservation.getReservationId();
            Part receipt = request.getPart("paymentSlip");
            String receiptMIMEType = receipt.getContentType();
            InputStream receiptStream = null;
            if (receipt != null) {
                receiptStream = receipt.getInputStream();
            }
            Payment payment = new Payment(userId, totalCost, receiptStream, receiptMIMEType, date, reservationId, "Pending",LocalTime.now());
            boolean paymentStatus = PaymentHandler.createPayment(payment);

            //Notification Handling
            String notificationMessage = "Reservation for "+slotId+" Created Successfully !! Our Team will Notify you after Payment Verification..\nReservation Id : "+reservationId;
            Notification notification = new Notification(userId, "Reservation", notificationMessage, "unread", date);
            boolean notificationCreation = NotificationHandler.createNotification(notification);

            if (reservationStatus && paymentStatus && notificationCreation) {
                modalMessage = "Reservation Placed ! Wait for the Payment Confirmation..\n\nReservation Id : "+reservationId;
            } else {
                modalMessage = "Reservation Creation Failed !!";
            }

            HttpSession session = request.getSession();
            session.setAttribute("modalMessage", modalMessage);
            reloadSession(request);
            response.sendRedirect(request.getContextPath() + "/user-dashboard");
        }
    }

    public static void reloadSession(HttpServletRequest request) {
        //update slot statuses by checking with the current time
        ParkingSlotHandler.slotStatusUpdater();

        HttpSession session = request.getSession();
        String userId = (String) session.getAttribute("userId");
        String firstName = (String) session.getAttribute("firstName");
        String lastName = (String) session.getAttribute("lastName");

        HashMap<String, String> user = new HashMap<>();
        user.put("userId", userId);
        user.put("firstName", firstName);
        user.put("lastName", lastName);

        String vehicleType = request.getParameter("vehicleType");
        String status = request.getParameter("status");
        ArrayList<HashMap<String, String>> allSlots;

        if (vehicleType != null && status.isEmpty()) {
            allSlots = ParkingSlotHandler.getAllParkingSlots("vehicle", vehicleType, null);
        } else if (status != null &&  vehicleType.isEmpty()) {
            allSlots = ParkingSlotHandler.getAllParkingSlots("status", null, status);
        } else if (vehicleType != null && status != null) {
            allSlots = ParkingSlotHandler.getAllParkingSlots("both", vehicleType, status);
        } else {
            allSlots = ParkingSlotHandler.getAllParkingSlots(null, null, null);
        }

        request.setAttribute("user", user);
        request.setAttribute("allSlots", allSlots);

    }
}
