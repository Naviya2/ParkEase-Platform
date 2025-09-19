package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.ParkingSlotHandler;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "UserDashboard", urlPatterns = "/user-dashboard")
public class UserDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        getServletContext().getRequestDispatcher("/UserDashboard.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    public static void reloadSession(HttpServletRequest request) {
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
