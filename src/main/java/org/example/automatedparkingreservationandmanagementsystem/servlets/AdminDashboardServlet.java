package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.AdminDashboardHandler;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "AdminDashboard", urlPatterns = "/admin-dashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        request.getRequestDispatcher("/AdminDashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    public static void reloadSession(HttpServletRequest request) {
        HttpSession session = request.getSession();
        String adminId = (String) session.getAttribute("adminId");
        String firstName = (String) session.getAttribute("firstName");
        String lastName = (String) session.getAttribute("lastName");

        request.setAttribute("firstName", firstName);
        request.setAttribute("lastName", lastName);
        request.setAttribute("adminId", adminId);

        //displaying stats
        HashMap<String, Object> stats = AdminDashboardHandler.getStats();

        //displaying recent users
        ArrayList<HashMap<String, String>> recentUsers = AdminDashboardHandler.getRecentUsers();

        request.setAttribute("stats", stats);
        request.setAttribute("recentUsers", recentUsers);
    }
}
