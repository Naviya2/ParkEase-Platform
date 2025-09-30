package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.AdminUserManagementHandler;
import org.example.automatedparkingreservationandmanagementsystem.models.User;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "AdminUsers", urlPatterns = "/admin/users")
public class AdminUsersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        request.getRequestDispatcher("/AdminUserManagement.jsp").forward(request, response);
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
            LocalDate date = LocalDate.now();

            if (!password.equals(confirmPass)) {
                modalMessage = "Passwords are not match! please check and try again..";

            } else {
                User newUser = new User(firstName, lastName, email, password, contact, date);
                boolean added = AdminUserManagementHandler.addNewUsers(newUser);

                if (added) {
                    modalMessage = "New user added successfully !!";
                } else {
                    modalMessage = "Adding a new user process failed!!";
                }
            }

            reloadSession(request);
            request.setAttribute("modalMessage", modalMessage);
            request.getRequestDispatcher("/AdminUserManagement.jsp").forward(request, response);

        } else if (action.equals("edit")) {
            String userId = request.getParameter("userId");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            boolean edited = AdminUserManagementHandler.editUsers(userId, email, password);

            if (edited) {
                modalMessage = "User details changed successfully !";
            } else {
                modalMessage = "User details not changed !";
            }

            reloadSession(request);
            request.setAttribute("modalMessage", modalMessage);
            request.getRequestDispatcher("/AdminUserManagement.jsp").forward(request, response);

        } else if (action.equals("delete")) {
            String userId = request.getParameter("userId");
            boolean deleted = AdminUserManagementHandler.deleteUsers(userId);

            if (deleted) {
                modalMessage = "User deleted successfully!";
            } else {
                modalMessage = "User deletion Failed!";
            }

            reloadSession(request);
            request.setAttribute("modalMessage", modalMessage);
            request.getRequestDispatcher("/AdminUserManagement.jsp").forward(request, response);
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
        ArrayList<HashMap<String, String>> users = AdminUserManagementHandler.getAllUsers(search);
        request.setAttribute("allUsers", users);
    }
}
