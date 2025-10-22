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
        try(Connection conn = Database.getInstance().getConnection()) {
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

    //Update slot status and reservation status automatically
    public static void slotStatusUpdater() {
        Time currentTime = Time.valueOf(LocalTime.now());
        Date currentDate = Date.valueOf(LocalDate.now());

        try(Connection conn = Database.getInstance().getConnection()) {
            String query = "SELECT slotId, reservationDate, startTime, endTime, bookingID FROM booking WHERE reservationDate = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setDate(1, currentDate);
            ResultSet rs = ps.executeQuery();

            //update past time ended reservation's slots
            if (!rs.next()) {
                String getQuery = "SELECT b.slotId, b.reservationDate, b.bookingID FROM booking b, parkingslot p WHERE b.slotId = p.slotId AND p.status = 'OCCUPIED'";
                ps = conn.prepareStatement(getQuery);
                rs = ps.executeQuery();
                while (rs.next()) {
                    String slotId = rs.getString(1);
                    Date rsvDate = rs.getDate(2);
                    String reservationId = rs.getString(3);
                    if (rsvDate.before(currentDate)) {
                        String updateSlotStatusQuery = "UPDATE parkingslot SET status = ? WHERE slotId = ?";
                        PreparedStatement ps2 = conn.prepareStatement(updateSlotStatusQuery);
                        ps2.setString(1, "AVAILABLE");
                        ps2.setString(2, slotId);
                        ps2.executeUpdate();

                        //update reservation's status to completed
                        ReservationHandler.editReservationStatus(reservationId, "Completed");
                    }
                }
            //update today's reservations
            } else {
                while (rs.next()) {
                    String slotId = rs.getString("slotId");
                    Time startTime = rs.getTime("startTime");
                    Time endTime = rs.getTime("endTime");
                    String reservationId = rs.getString("bookingID");

                    String updateSlotStatusQuery = "UPDATE parkingslot SET status = ? WHERE slotId = ?";
                    PreparedStatement ps3 = conn.prepareStatement(updateSlotStatusQuery);

                    if (currentTime.after(startTime) && currentTime.before(endTime)) {
                        ps3.setString(1, "OCCUPIED");
                        ps3.setString(2, slotId);
                    } else {
                        ps3.setString(1, "AVAILABLE");
                        ps3.setString(2, slotId);

                        //update reservation's status to completed
                        ReservationHandler.editReservationStatus(reservationId, "Completed");

                    }
                    ps3.executeUpdate();
                }
            }

        } catch (SQLException e) {
            System.out.println("Error: "+e.getMessage());
        }
    }
}
