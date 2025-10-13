package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import java.sql.*;
import java.time.LocalDate;
import java.time.LocalTime;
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

    public static void slotStatusUpdater() {
        Time currentTime = Time.valueOf(LocalTime.now());
        Date currentDate = Date.valueOf(LocalDate.now());

        try(Connection conn = Database.getConnection()) {
            String query = "SELECT slotId, reservationDate, startTime, endTime FROM booking WHERE reservationDate = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setDate(1, currentDate);
            ResultSet rs = ps.executeQuery();

            if (rs != null) {
                while (rs.next()) {
                    String slotId = rs.getString("slotId");
                    Time startTime = rs.getTime("startTime");
                    Time endTime = rs.getTime("endTime");

                    String updateSlotStatusQuery = "UPDATE parkingslot SET status = ? WHERE slotId = ?";
                    PreparedStatement ps2 = conn.prepareStatement(updateSlotStatusQuery);
                    
                    if (currentTime.after(startTime) && currentTime.before(endTime)) {
                        ps2.setString(1, "OCCUPIED");
                        ps2.setString(2, slotId);
                    } else {
                        ps2.setString(1, "AVAILABLE");
                        ps2.setString(2, slotId);
                    }
                    ps2.executeUpdate();
                }
            } else {
                System.out.println("No bookings found on "+currentDate+" !");
            }


        } catch (SQLException e) {
            System.out.println("Error: "+e.getMessage());
        }
    }
}
