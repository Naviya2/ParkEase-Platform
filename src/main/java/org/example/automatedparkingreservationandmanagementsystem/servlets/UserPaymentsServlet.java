package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.PaymentHandler;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "UserPayments", urlPatterns = "/user-payments")
public class UserPaymentsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        request.getRequestDispatcher("/UserPayments.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action.equals("delete")) {
            String paymentId = request.getParameter("paymentId");
            String reservationId = request.getParameter("reservationId");

            boolean deleted = PaymentHandler.deletePayment(paymentId, reservationId);
            if (deleted) {
                request.setAttribute("successMessage", "Both Payment and Reservation Deleted Successfully!");
            } else {
                request.setAttribute("errorMessage", "Deletion Failed !");
            }
            reloadSession(request);
            request.getRequestDispatcher("/UserPayments.jsp").forward(request, response);
        }
    }

    public static void reloadSession(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String userId = (String) session.getAttribute("userId");
        ArrayList<HashMap<String, String>> allPayments = PaymentHandler.getAllPayments(userId);
        request.setAttribute("userPayments", allPayments);
    }
}
