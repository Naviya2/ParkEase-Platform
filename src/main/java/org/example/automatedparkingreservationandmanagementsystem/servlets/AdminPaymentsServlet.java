package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.PaymentHandler;

import java.io.IOException;
import java.sql.Date;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "AdminPayments", urlPatterns = "/admin/payments")
public class AdminPaymentsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        request.getRequestDispatcher("/AdminPayments.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String paymentId = request.getParameter("paymentId");
        String newStatus = request.getParameter("newStatus");
        boolean edited = PaymentHandler.editPaymentStatus(newStatus, paymentId);

        if (edited) {
            request.setAttribute("successMessage", "Payment "+newStatus+" ...");
        } else {
            request.setAttribute("errorMessage", "Status update failed !!");
        }

        reloadSession(request);
        request.getRequestDispatcher("/AdminPayments.jsp").forward(request, response);
    }

    private static void reloadSession(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        String adminId = (String) session.getAttribute("adminId");
        String firstName = (String) session.getAttribute("firstName");
        String lastName = (String) session.getAttribute("lastName");

        request.setAttribute("firstName", firstName);
        request.setAttribute("lastName", lastName);
        request.setAttribute("adminId", adminId);

        String status = request.getParameter("statusFilter");
        String dateX = request.getParameter("dateFilter");
        Date date = null;

        if (dateX != null && !dateX.trim().isEmpty()) {
            date = Date.valueOf(dateX);
        }

        if (status == null || status.isEmpty()) {
            status = null;
        }

        ArrayList<HashMap<String, String>> paymentDetails = PaymentHandler.getAllPaymentsForAdminPanel(status, date);
        HashMap<String, Integer> stats = PaymentHandler.getStats();

        request.setAttribute("allPayments", paymentDetails);
        request.setAttribute("confirmedPaymentsCount", stats.get("Approved"));
        request.setAttribute("pendingPaymentsCount", stats.get("Pending"));
        request.setAttribute("refundedPaymentsCount", stats.get("Refunded"));
        request.setAttribute("rejectedPaymentsCount", stats.get("Rejected"));
    }
}
