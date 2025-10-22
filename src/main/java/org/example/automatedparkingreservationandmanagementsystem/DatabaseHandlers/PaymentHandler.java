package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import org.example.automatedparkingreservationandmanagementsystem.models.Payment;

import java.io.InputStream;
import java.io.PipedReader;
import java.sql.*;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.HashMap;

public class PaymentHandler {
    public static boolean createPayment(Payment payment) {
        boolean created = false;
        String paymentId = payment.getPaymentId();
        String userId = payment.getUserId();
        InputStream receipt = payment.getReceipt();
        String receiptMIMEType = payment.getReceiptMimeType();
        double amount = payment.getAmount();
        String reservationId = payment.getReservationId();
        String status = payment.getStatus();
        LocalDate date = payment.getDate();
        LocalTime time = payment.getTime();

        try(Connection conn = Database.getInstance().getConnection()) {
            String createQuery = "INSERT INTO payment (paymentId, userId, receipt, receiptMIMEType, bookingId, date, time, amount, status) VALUES(?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = conn.prepareStatement(createQuery);

            pst.setString(1, paymentId);
            pst.setString(2, userId);
            pst.setBlob(3, receipt);
            pst.setString(4, receiptMIMEType);
            pst.setString(5, reservationId);
            pst.setDate(6, Date.valueOf(date));
            pst.setTime(7, Time.valueOf(time));
            pst.setDouble(8, amount);
            pst.setString(9, status);

            pst.executeUpdate();
            created = true;

        } catch (SQLException e) {
            System.out.println("Error Occured while Creating Payment !\n Error : "+e.getMessage());
        }
        return created;
    }

    public static ArrayList<HashMap<String, String>> getAllPayments(String userId) {
        ArrayList<HashMap<String, String>> allPayments = new ArrayList<>();

        try(Connection conn = Database.getInstance().getConnection()) {
            String getQuery = "SELECT * FROM payment WHERE userId = ?";
            PreparedStatement pst = conn.prepareStatement(getQuery);
            pst.setString(1, userId);

            ResultSet rs = pst.executeQuery();
            while(rs.next()) {
                HashMap<String, String> paymentDetails = new HashMap<>();
                paymentDetails.put("paymentId", rs.getString("paymentId"));
                paymentDetails.put("userId", rs.getString("userId"));
                paymentDetails.put("reservationId", rs.getString("bookingId"));
                paymentDetails.put("date", rs.getDate("date").toString());
                paymentDetails.put("time", rs.getTime("time").toString());
                paymentDetails.put("amount", String.valueOf(rs.getDouble("amount")));
                paymentDetails.put("status", rs.getString("status"));

                allPayments.add(paymentDetails);
            }
        } catch(SQLException e) {
            System.out.println("Error occurred while loading payments..\nError: "+e.getMessage());
        }

        return allPayments;
    }

    public static boolean deletePayment(String paymentId, String reservationId) {
        try(Connection conn = Database.getInstance().getConnection()) {
            String deletePaymentQuery = "DELETE FROM payment WHERE paymentId = ?";
            String deleteReservationQuery = "DELETE FROM booking WHERE bookingID = ?";

            PreparedStatement ps1 = conn.prepareStatement(deletePaymentQuery);
            PreparedStatement ps2 = conn.prepareStatement(deleteReservationQuery);

            ps1.setString(1, paymentId);
            ps2.setString(1, reservationId);

            ps1.executeUpdate();
            ps2.executeUpdate();

            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while deleting the payment record! \nError: "+e.getMessage());
            return false;
        }

    }

    public static ArrayList<HashMap<String, String>> getAllPaymentsForAdminPanel(String status, Date date) {
        ArrayList<HashMap<String, String>> allPayments = new ArrayList<>();
        String getQuery = "";

        try(Connection conn = Database.getInstance().getConnection()) {
            PreparedStatement pst;
            if (status == null && date == null) {
                getQuery = "SELECT * FROM payment";
                pst = conn.prepareStatement(getQuery);

            } else if (status != null && date == null) {
                getQuery = "SELECT * FROM payment WHERE status = ?";
                pst = conn.prepareStatement(getQuery);
                pst.setString(1, status);

            } else if (status == null && date != null) {
                getQuery = "SELECT * FROM payment WHERE date = ?";
                pst = conn.prepareStatement(getQuery);
                pst.setDate(1, date);

            } else {
                getQuery = "SELECT * FROM payment WHERE status = ? AND date = ?";
                pst = conn.prepareStatement(getQuery);
                pst.setString(1, status);
                pst.setDate(2, date);
            }

            ResultSet rs = pst.executeQuery();
            while(rs.next()) {
                HashMap<String, String> paymentDetails = new HashMap<>();
                paymentDetails.put("paymentId", rs.getString("paymentId"));
                paymentDetails.put("userId", rs.getString("userId"));
                paymentDetails.put("reservationId", rs.getString("bookingId"));
                paymentDetails.put("date", rs.getDate("date").toString());
                paymentDetails.put("time", rs.getTime("time").toString());
                paymentDetails.put("amount", String.valueOf(rs.getDouble("amount")));
                paymentDetails.put("status", rs.getString("status"));

                allPayments.add(paymentDetails);
            }
        } catch(SQLException e) {
            System.out.println("Error occurred while loading payments..\nError: "+e.getMessage());
        }

        return allPayments;
    }

    public static HashMap<String, Integer> getStats() {
        HashMap<String, Integer> stats = new HashMap<>();

        try (Connection conn = Database.getInstance().getConnection()) {
            String query = "SELECT status, COUNT(*) FROM payment GROUP BY status";
            PreparedStatement ps = conn.prepareStatement(query);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                stats.put(rs.getString(1), rs.getInt(2));
            }
            return stats;
        } catch (SQLException e) {
            System.out.println("Error occurred while getting payments stats..\nError: "+e.getMessage());
            return null;
        }
    }

    public static boolean editPaymentStatus (String status, String paymentId) {
        try (Connection conn = Database.getInstance().getConnection()) {
            String updateQuery = "UPDATE payment SET status = ? WHERE paymentId = ?";
            PreparedStatement ps = conn.prepareStatement(updateQuery);
            ps.setString(1, status);
            ps.setString(2, paymentId);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while editing payment status..\nError: "+e.getMessage());
            return false;
        }
    }
}
