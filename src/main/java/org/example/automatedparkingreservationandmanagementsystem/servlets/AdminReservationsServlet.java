package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.AdminManagementHandler;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.ReservationHandler;
import org.example.automatedparkingreservationandmanagementsystem.models.Admin;

import java.io.IOException;
import java.time.LocalDate;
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
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");
            String contact = request.getParameter("contactNumber");
            String password = request.getParameter("password");
            String confirmPass = request.getParameter("confirmPassword");
            String role = request.getParameter("role");
            LocalDate date = LocalDate.now();


            Admin newAdmin = new Admin(firstName, lastName, email, password, contact, date, role);
            boolean added = AdminManagementHandler.addNewAdmin(newAdmin);

            if (added) {
                modalMessage = "New admin added successfully !!";
            } else {
                modalMessage = "Adding a new admin process failed!!";
            }


            reloadSession(request);
            request.setAttribute("modalMessage", modalMessage);
            request.getRequestDispatcher("/AdminReservations.jsp").forward(request, response);

        } else if (action.equals("edit")) {
            String adminId = request.getParameter("adminId");
            String role = request.getParameter("role");
            boolean edited = AdminManagementHandler.editAdmins(adminId, role);

            if (edited) {
                modalMessage = "Admin details changed successfully !";
            } else {
                modalMessage = "Admin details not changed !";
            }

            reloadSession(request);
            request.setAttribute("modalMessage", modalMessage);
            request.getRequestDispatcher("/AdminReservations.jsp").forward(request, response);

        } else if (action.equals("delete")) {
            String adminId = request.getParameter("adminId");
            boolean deleted = AdminManagementHandler.deleteAdmins(adminId);

            if (deleted) {
                modalMessage = "Admin deleted successfully!";
            } else {
                modalMessage = "Admin deletion Failed!";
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
        request.setAttribute("allReservations", allReservations);
    }
}
