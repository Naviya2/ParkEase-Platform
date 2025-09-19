package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;

public class ParkingSlotHandler {
    public static ArrayList<HashMap<String, String>> getAllParkingSlots(String varType, String var1, String var2) {
        ArrayList<HashMap<String, String>> allSlots = new ArrayList<>();
        String query = "";
        if (varType == null) {
            query = "SELECT * FROM parkingslot";
        } else if (varType.equals("vehicle")) {
            query = "SELECT * FROM parkingslot WHERE vehicleType = ?";
        } else if (varType.equals("status")) {
            query = "SELECT * FROM parkingslot WHERE status = ?";
        } else if (varType.equals("both")) {
            query = "SELECT * FROM parkingslot WHERE vehicleType = ? AND status = ?";
        } else {
            query = "SELECT * FROM parkingslot";
        }
        try(Connection conn = Database.getConnection()) {
            PreparedStatement pst = conn.prepareStatement(query);
            if (var1 != null && var2 == null) {
                pst.setString(1, var1);
            } else if (var1 == null && var2 != null) {
                pst.setString(1, var2);
            } else if (var2 != null) {
                pst.setString(1, var1);
                pst.setString(2, var2);
            }

            ResultSet rs = pst.executeQuery();

            while(rs.next()) {
                HashMap<String, String> slotDetails = new HashMap<>();
                slotDetails.put("slotId", rs.getString("slotId"));
                slotDetails.put("vehicleType", rs.getString("vehicleType"));
                slotDetails.put("status", rs.getString("status"));
                slotDetails.put("rate", rs.getString("rate"));
                slotDetails.put("slotLocation", rs.getString("slotLocation"));

                allSlots.add(slotDetails);
            }

        } catch (SQLException e) {
            System.out.println("Error : "+e.getMessage());
        }
        return allSlots;
    }
}
