package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.ReservationHandler;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "UserReservations", urlPatterns = "/user-reservations")
public class UserReservationsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        request.getRequestDispatcher("UserReservations.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    public static void reloadSession(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String userId = (String) session.getAttribute("userId");
        if (userId == null) {
            System.out.println("User ID is null");
        }

        ArrayList<HashMap<String, String>> allReservations = ReservationHandler.getAllReservations(userId);
        request.setAttribute("userBookings", allReservations);
    }
}
