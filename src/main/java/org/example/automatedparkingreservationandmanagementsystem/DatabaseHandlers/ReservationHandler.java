package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import org.example.automatedparkingreservationandmanagementsystem.models.ParkingSlot;
import org.example.automatedparkingreservationandmanagementsystem.models.Reservation;

import java.sql.*;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.HashMap;

public class ReservationHandler {
    public static boolean createReservation(Reservation reservation) {
        boolean created = false;
        String reservationId = reservation.getReservationId();
        String userId = reservation.getUserId();
        String reservationStatus = reservation.getReservationStatus();
        double reservationCost = reservation.getReservationCost();
        LocalTime startTime = reservation.getStartTime();
        LocalTime endTime = reservation.getEndTime();
        String vehicleNumber = reservation.getVehicleNumber();
        LocalDate reservationDate = reservation.getReservationDate();

        ParkingSlot slot = reservation.getParkingSlot();
        String slotId = slot.getSlotID();
        String vehicleType = slot.getSlotType();

        try(Connection conn = Database.getInstance().getConnection()) {
            String createQuery = "INSERT INTO booking (bookingID, userId, slotId, reservationDate, startTime, endTime, vehicleType, vehicleNumber, cost, status) VALUES(?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pst1 = conn.prepareStatement(createQuery);

            pst1.setString(1, reservationId);
            pst1.setString(2, userId);
            pst1.setString(3, slotId);
            pst1.setDate(4, Date.valueOf(reservationDate));
            pst1.setTime(5, Time.valueOf(startTime));
            pst1.setTime(6, Time.valueOf(endTime));
            pst1.setString(7, vehicleType);
            pst1.setString(8, vehicleNumber);
            pst1.setDouble(9, reservationCost);
            pst1.setString(10, reservationStatus);

            pst1.executeUpdate();
            created = true;

        } catch (SQLException e) {
            System.out.println("Error Occurred while Creating Reservation !\n Error : "+e.getMessage());
        }
        return created;
    }

    public static ArrayList<HashMap<String, String>> getAllReservations(String userId) {
        ArrayList<HashMap<String, String>> allReservations = new ArrayList<>();

        try(Connection conn = Database.getInstance().getConnection()) {
            String getQuery = "SELECT * FROM booking WHERE userId = ?";
            PreparedStatement pst = conn.prepareStatement(getQuery);
            pst.setString(1, userId);

            ResultSet rs = pst.executeQuery();
            while(rs.next()) {
                HashMap<String, String> reservationDetails = new HashMap<>();
                reservationDetails.put("reservationId", rs.getString("bookingID"));
                reservationDetails.put("userId", rs.getString("userId"));
                reservationDetails.put("slotId", rs.getString("slotId"));
                reservationDetails.put("date", rs.getDate("reservationDate").toString());
                reservationDetails.put("startTime", rs.getTime("startTime").toString());
                reservationDetails.put("endTime", rs.getTime("endTime").toString());
                reservationDetails.put("vehicleType", rs.getString("vehicleType"));
                reservationDetails.put("vehicleNumber", rs.getString("vehicleNumber"));
                reservationDetails.put("cost", String.valueOf(rs.getDouble("cost")));
                reservationDetails.put("status", rs.getString("status"));

                allReservations.add(reservationDetails);
            }
        } catch(SQLException e) {
            System.out.println("Error occurred while loading reservations..\nError: "+e.getMessage());
        }

        return allReservations;
    }

    public static ArrayList<HashMap<String, String>> getAllReservationsForAdminPanel(String search, String filter) {
        ArrayList<HashMap<String, String>> allReservations = new ArrayList<>();

        try (Connection conn = Database.getInstance().getConnection()) {
            PreparedStatement pst;
            String getQuery;

            if ((search == null || search.isEmpty()) && (filter == null || filter.isEmpty())) {
                getQuery = "SELECT * FROM booking";
                pst = conn.prepareStatement(getQuery);

            } else if ((search == null || search.isEmpty()) && (filter != null && !filter.isEmpty())) {
                getQuery = "SELECT * FROM booking WHERE status = ?";
                pst = conn.prepareStatement(getQuery);
                pst.setString(1, filter);

            } else if ((filter == null || filter.isEmpty()) && (search != null && !search.isEmpty())) {
                getQuery = "SELECT * FROM booking WHERE bookingID LIKE ?";
                pst = conn.prepareStatement(getQuery);
                pst.setString(1, search + '%');

            } else {
                getQuery = "SELECT * FROM booking WHERE bookingID LIKE ? AND status = ?";
                pst = conn.prepareStatement(getQuery);
                pst.setString(1, search + '%');
                pst.setString(2, filter);
            }

            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                HashMap<String, String> reservationDetails = new HashMap<>();
                reservationDetails.put("reservationId", rs.getString("bookingID"));
                reservationDetails.put("userId", rs.getString("userId"));
                reservationDetails.put("slotId", rs.getString("slotId"));
                reservationDetails.put("date", rs.getDate("reservationDate").toString());
                reservationDetails.put("startTime", rs.getTime("startTime").toString());
                reservationDetails.put("endTime", rs.getTime("endTime").toString());
                reservationDetails.put("vehicleType", rs.getString("vehicleType"));
                reservationDetails.put("vehicleNumber", rs.getString("vehicleNumber"));
                reservationDetails.put("cost", String.valueOf(rs.getDouble("cost")));
                reservationDetails.put("status", rs.getString("status"));

                allReservations.add(reservationDetails);
            }
        } catch (SQLException e) {
            System.out.println("Error occurred while loading reservations..\nError: " + e.getMessage());
        }

        return allReservations;
    }

    public static boolean editReservationStatus(String reservationId, String status) {
        try (Connection conn = Database.getInstance().getConnection()) {
            String updateQuery = "UPDATE booking SET status = ? WHERE bookingID = ?";
            PreparedStatement ps = conn.prepareStatement(updateQuery);
            ps.setString(1, status);
            ps.setString(2, reservationId);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error while editing status of the reservation\nError: "+e.getMessage());
            return false;
        }
    }

    public static boolean editReservationDetails(String reservationId, String slotId, LocalTime startTime, LocalTime endTime, double updatedCost) {
        try (Connection conn = Database.getInstance().getConnection()) {
            String updateQuery = "UPDATE booking SET slotId = ?, startTime = ?, endTime = ?, cost = ? WHERE bookingID = ?";
            PreparedStatement ps = conn.prepareStatement(updateQuery);
            ps.setString(1, slotId);
            ps.setTime(2, Time.valueOf(startTime));
            ps.setTime(3, Time.valueOf(endTime));
            ps.setDouble(4, updatedCost);
            ps.setString(5, reservationId);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error while editing status of the reservation\nError: "+e.getMessage());
            return false;
        }
    }

    public static boolean deleteReservation(String reservationId, String slotId) {
        try (Connection conn = Database.getInstance().getConnection()) {
            String deleteQuery = "DELETE FROM booking WHERE bookingID = ?";
            PreparedStatement ps = conn.prepareStatement(deleteQuery);
            ps.setString(1, reservationId);
            ps.executeUpdate();

            //update slot status to available
            String updateSlotStatusQuery = "UPDATE parkingslot SET status = ? WHERE slotId = ?";
            PreparedStatement ps1 = conn.prepareStatement(updateSlotStatusQuery);
            ps1.setString(1, "AVAILABLE");
            ps1.setString(2, slotId);
            ps1.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error while editing status of the reservation\nError: "+e.getMessage());
            return false;
        }
    }

}
