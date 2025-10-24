package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import org.example.automatedparkingreservationandmanagementsystem.models.ParkingSlot;

import java.math.BigDecimal;
import java.sql.*;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.HashMap;

public class ParkingSlotHandler {
    public static boolean addParkingSlots(ParkingSlot parkingSlot) {
        String slotId = parkingSlot.getSlotID();
        String vehicleType = parkingSlot.getSlotType();
        String location = parkingSlot.getSlotLocation();
        String status = parkingSlot.getSlotStatus();
        double rate = parkingSlot.getRate();

        try (Connection conn = Database.getInstance().getConnection()) {
            String insertQuery = "INSERT INTO parkingslot (slotId, vehicleType, rate, slotLocation, status) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(insertQuery);
            ps.setString(1, slotId);
            ps.setString(2, vehicleType);
            ps.setBigDecimal(3, BigDecimal.valueOf(rate));
            ps.setString(4, location);
            ps.setString(5, status);

            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while adding parking slot.. \nError: "+e.getMessage());
            return false;
        }
    }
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
                slotDetails.put("rate", String.valueOf(rs.getBigDecimal("rate")));
                slotDetails.put("slotLocation", rs.getString("slotLocation"));

                allSlots.add(slotDetails);
            }

        } catch (SQLException e) {
            System.out.println("Error : "+e.getMessage());
        }
        return allSlots;
    }

    public static ArrayList<HashMap<String, String>> getAllParkingSlots(String searchVal, String filterVal) {
        ArrayList<HashMap<String, String>> allSlots = new ArrayList<>();
        String query = "";
        try(Connection conn = Database.getInstance().getConnection()) {
            PreparedStatement pst;

            if ((searchVal == null || searchVal.isEmpty()) && (filterVal == null || filterVal.isEmpty())) {
                query = "SELECT * FROM parkingslot";
                pst =  conn.prepareStatement(query);

            } else if ((searchVal == null || searchVal.isEmpty()) && (filterVal != null || !filterVal.isEmpty())) {
                query = "SELECT * FROM parkingslot WHERE status = ?";
                pst =  conn.prepareStatement(query);
                pst.setString(1, filterVal);

            } else if ((searchVal != null || !searchVal.isEmpty()) && (filterVal == null || filterVal.isEmpty())) {
                query = "SELECT * FROM parkingslot WHERE slotId LIKE ?";
                pst =  conn.prepareStatement(query);
                pst.setString(1, searchVal + '%');

            } else {
                query = "SELECT * FROM parkingslot WHERE status = ? AND slotId LIKE ?";
                pst =  conn.prepareStatement(query);
                pst.setString(1, filterVal);
                pst.setString(2, searchVal + '%');
            }

            ResultSet rs = pst.executeQuery();

            while(rs.next()) {
                HashMap<String, String> slotDetails = new HashMap<>();
                slotDetails.put("slotId", rs.getString("slotId"));
                slotDetails.put("vehicleType", rs.getString("vehicleType"));
                slotDetails.put("status", rs.getString("status"));
                slotDetails.put("rate", String.valueOf(rs.getBigDecimal("rate")));
                slotDetails.put("slotLocation", rs.getString("slotLocation"));

                allSlots.add(slotDetails);
            }

        } catch (SQLException e) {
            System.out.println("Error : "+e.getMessage());
        }
        return allSlots;
    }

    public static boolean editSlot(String slotId, String status, String slotRate) {
        try (Connection conn = Database.getInstance().getConnection()) {
            String query = "UPDATE parkingslot SET status = ?, rate = ? WHERE slotId = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, status);
            BigDecimal decimal = new BigDecimal(slotRate);
            ps.setBigDecimal(2, decimal);
            ps.setString(3, slotId);

            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while editing slot details..\nError: "+e.getMessage());
            return false;
        }
    }

    public static boolean deleteSlot(String slotId) {
        try (Connection conn = Database.getInstance().getConnection()) {
            String query = "DELETE FROM parkingslot WHERE slotId = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, slotId);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while deleting the slot..\nError: "+e.getMessage());
            return false;
        }
    }

    public static HashMap<String, Integer> slotStats () {
        try (Connection conn = Database.getInstance().getConnection()) {
            HashMap<String, Integer> stats = new HashMap<>();
            String query1 = "SELECT status, COUNT(*) FROM parkingslot GROUP BY status";
            PreparedStatement ps1 = conn.prepareStatement(query1);
            ResultSet rs1 = ps1.executeQuery();
            while (rs1.next()) {
                stats.put(rs1.getString(1), rs1.getInt(2));
            }

            //getting total parkingslots count
            String query2 = "SELECT COUNT(*) FROM parkingslot";
            PreparedStatement ps2 = conn.prepareStatement(query2);
            ResultSet rs2 =ps2.executeQuery();
            if (rs2.next()) {
                stats.put("Total", rs2.getInt(1));
            }

            return  stats;

        } catch (SQLException e) {
            System.out.println("Error occurred while getting stats of slots..\nError: "+e.getMessage());
            return null;
        }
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

                    } else if (currentTime.after(endTime)){
                        ps3.setString(1, "AVAILABLE");
                        ps3.setString(2, slotId);

                        //update reservation's status to completed
                        ReservationHandler.editReservationStatus(reservationId, "Completed");

                    } else {
                        ps3.setString(1, "AVAILABLE");
                        ps3.setString(2, slotId);
                    }
                    ps3.executeUpdate();
                }
            }

        } catch (SQLException e) {
            System.out.println("Error: "+e.getMessage());
        }
    }
}
