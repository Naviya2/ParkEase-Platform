package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.ParkingSlotHandler;
import org.example.automatedparkingreservationandmanagementsystem.models.ParkingSlot;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "ParkingSlotManagementServlet", urlPatterns = "/admin/parking-slots")
public class ParkingSlotManagementServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        request.getRequestDispatcher("/AdminParkingSlotManagement.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String modalMessage = "";
        if (action.equals("create")) {
            String slotId = request.getParameter("slotID");
            String vehicleType = request.getParameter("vehicleType");
            String slotStatus = request.getParameter("slotStatus");
            String rate = request.getParameter("rate");
            String location = request.getParameter("slotLocation");

            ParkingSlot newSlot = new ParkingSlot(slotId,vehicleType, slotStatus,location,Double.parseDouble(rate));
            boolean created = ParkingSlotHandler.addParkingSlots(newSlot);

            if (created) {
                modalMessage = "Parking Slot Added Successfully ..";
            } else {
                modalMessage = "Parking Slot Adding Failed !";
            }

        } else if (action.equals("edit")) {
            String slotID = request.getParameter("slotID");
            String newStatus = request.getParameter("slotStatus");
            String newRate = request.getParameter("rate");

            boolean edited = ParkingSlotHandler.editSlot(slotID,newStatus,newRate);

            if (edited) {
                modalMessage = "Parking Slot Edited Successfully ..";
            } else {
                modalMessage = "Parking Slot Editing Failed !";
            }

        } else if (action.equals("delete")) {
            String slotID = request.getParameter("slotId");
            boolean deleted = ParkingSlotHandler.deleteSlot(slotID);

            if (deleted) {
                modalMessage = "Parking Slot Deleted Successfully ..";
            } else {
                modalMessage = "Parking Slot Deletion Failed !";
            }
        }
        HttpSession session = request.getSession();
        session.setAttribute("modalMessage", modalMessage);
        response.sendRedirect(request.getContextPath() + "/admin/parking-slots");
    }

    private static void reloadSession(HttpServletRequest request) {
        HttpSession session = request.getSession();
        String adminId = (String) session.getAttribute("adminId");
        String firstName = (String) session.getAttribute("firstName");
        String lastName = (String) session.getAttribute("lastName");

        request.setAttribute("firstName", firstName);
        request.setAttribute("lastName", lastName);
        request.setAttribute("adminId", adminId);

        String searchVal = request.getParameter("search");
        String filterVal = request.getParameter("status");
        ArrayList<HashMap<String, String>> getAllSlots = ParkingSlotHandler.getAllParkingSlots(searchVal,filterVal);
        request.setAttribute("parkingSlots", getAllSlots);

        HashMap<String, Integer> stats = ParkingSlotHandler.slotStats();
        request.setAttribute("availableSlotsCount", stats.get("AVAILABLE"));
        request.setAttribute("occupiedSlotsCount", stats.get("OCCUPIED"));
        request.setAttribute("totalSlotsCount", stats.get("Total"));

    }
}
