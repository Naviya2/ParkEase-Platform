package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.LoginHandler;
import org.example.automatedparkingreservationandmanagementsystem.models.Admin;
import org.example.automatedparkingreservationandmanagementsystem.models.User;

import java.io.IOException;

@WebServlet(name="AdminLogin", urlPatterns = "/admin-login")
public class AdminLoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        getServletContext().getRequestDispatcher("/AdminLogin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role_ = request.getParameter("userRole");

        Admin admin = LoginHandler.adminLoginHandler(email, password, role_);

        if (admin != null) {
            String adminId = admin.getUserID();
            String firstName = admin.getFirstName();
            String lastName = admin.getLastName();
            String role = admin.getRole();
            HttpSession session = request.getSession();
            session.setAttribute("adminId", adminId);
            session.setAttribute("firstName", firstName);
            session.setAttribute("lastName", lastName);
            session.setAttribute("role", role);

            response.sendRedirect("admin-dashboard");
        } else {
            request.setAttribute("error", "Login Failed !! Email or Password or Role is Incorrect.");
            request.getRequestDispatcher("/AdminLogin.jsp").forward(request, response);
        }
    }
}
