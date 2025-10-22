package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import org.eclipse.tags.shaded.org.apache.bcel.generic.SWAP;
import org.example.automatedparkingreservationandmanagementsystem.models.SupportTicket;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;

public class SupportTicketsHandler {
    public static boolean createTicket(SupportTicket ticket) {
        String ticketId = ticket.getTicketId();
        String userId = ticket.getCreatedUser();
        String description = ticket.getDescription();
        String status = ticket.getStatus();
        String priority = ticket.getPriority();
        String issueType = ticket.getIssueType();
        String relatedSlotId = ticket.getRelatedSlotId();
        LocalDate date = ticket.getDate();


        try (Connection conn = Database.getInstance().getConnection()){
            String insertQuery = "INSERT INTO supportticket(ticketID, createdUser, description, date, issueType, relatedSlotId, status, priority) VALUES(?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = conn.prepareStatement(insertQuery);

            pst.setString(1, ticketId);
            pst.setString(2, userId);
            pst.setString(3, description);
            pst.setDate(4, Date.valueOf(date));
            pst.setString(5, issueType);
            pst.setString(6, relatedSlotId);
            pst.setString(7, status);
            pst.setString(8, priority);
            pst.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while creating ticket... \nError: "+e.getMessage());
            return false;
        }
    }

    public static ArrayList<HashMap<String, String>> getCurrentUserTickets(String userId) {
        ArrayList<HashMap<String, String>> currentUserTickets = new ArrayList<>();

        try(Connection conn = Database.getInstance().getConnection()) {
            String getQuery = "SELECT * FROM supportticket WHERE createdUser = ?";
            PreparedStatement pst = conn.prepareStatement(getQuery);
            pst.setString(1, userId);

            ResultSet rs = pst.executeQuery();
            while(rs.next()) {
                HashMap<String, String> ticketDetails = new HashMap<>();
                ticketDetails.put("ticketId", rs.getString("ticketID"));
                ticketDetails.put("createdUser", rs.getString("createdUser"));
                ticketDetails.put("description", rs.getString("description"));
                ticketDetails.put("status", rs.getString("status"));
                ticketDetails.put("relatedSlotId", rs.getString("relatedSlotId"));
                ticketDetails.put("issueType", rs.getString("issueType"));
                ticketDetails.put("date", rs.getDate("date").toString());
                ticketDetails.put("priority", rs.getString("priority"));
                ticketDetails.put("response", rs.getString("response"));

                currentUserTickets.add(ticketDetails);
            }
        } catch(SQLException e) {
            System.out.println("Error occurred while loading reservations..\nError: "+e.getMessage());
        }

        return currentUserTickets;
    }

    public static ArrayList<HashMap<String, String>> getAllTickets(String status) {
        ArrayList<HashMap<String, String>> allTickets = new ArrayList<>();

        try(Connection conn = Database.getInstance().getConnection()) {
            String getQuery;
            PreparedStatement pst;
            if (status != null) {
               getQuery = "SELECT * FROM supportticket WHERE status = ?";
               pst = conn.prepareStatement(getQuery);
               pst.setString(1, status);

            } else  {
                getQuery = "SELECT * FROM supportticket";
                pst = conn.prepareStatement(getQuery);
            }

            ResultSet rs = pst.executeQuery();
            while(rs.next()) {
                HashMap<String, String> ticketDetails = new HashMap<>();
                ticketDetails.put("ticketId", rs.getString("ticketID"));
                ticketDetails.put("createdUser", rs.getString("createdUser"));
                ticketDetails.put("description", rs.getString("description"));
                ticketDetails.put("status", rs.getString("status"));
                ticketDetails.put("relatedSlotId", rs.getString("relatedSlotId"));
                ticketDetails.put("issueType", rs.getString("issueType"));
                ticketDetails.put("date", rs.getDate("date").toString());
                ticketDetails.put("priority", rs.getString("priority"));
                ticketDetails.put("response", rs.getString("response"));

                allTickets.add(ticketDetails);
            }
        } catch(SQLException e) {
            System.out.println("Error occurred while loading reservations..\nError: "+e.getMessage());
        }

        return allTickets;
    }

    public static boolean editTicket(String ticketId, String content) {
        try (Connection conn = Database.getInstance().getConnection()) {
            String updateQuery = "UPDATE supportticket SET description = ? WHERE ticketID = ?";
            PreparedStatement ps = conn.prepareStatement(updateQuery);
            ps.setString(1, content);
            ps.setString(2, ticketId);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("Error occurred while editing the support ticket..\nError: "+e.getMessage());
            return false;
        }
    }

    public static boolean deleteTicket(String ticketId) {
        try (Connection conn = Database.getInstance().getConnection()) {
            String deleteQuery = "DELETE FROM supportticket WHERE ticketID = ?";
            PreparedStatement ps = conn.prepareStatement(deleteQuery);
            ps.setString(1, ticketId);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("Error occurred while deleting support ticket..\nError: "+e.getMessage());
            return false;
        }
    }

    public static HashMap<String, Integer> getStats() {
        HashMap<String, Integer> stats = new HashMap<>();

        try (Connection conn = Database.getInstance().getConnection()) {
            String query = "SELECT status, COUNT(*) FROM supportticket GROUP BY status";
            PreparedStatement ps = conn.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String status = rs.getString(1);
                int count = rs.getInt(2);
                stats.put(status, count);
            }

            return stats;

        } catch(SQLException e) {
            System.out.println("Error occurred while loading statistics of tickets to admin panel\nError: "+e.getMessage());
            return null;
        }

    }

    public static boolean replyToTicket(String ticketId, String replyMessage, String status) {
        try (Connection conn = Database.getInstance().getConnection()) {
            String updateQuery = "UPDATE supportticket SET response = ?, status = ? WHERE ticketID = ?";
            PreparedStatement ps = conn.prepareStatement(updateQuery);
            ps.setString(1, replyMessage);
            ps.setString(2, status);
            ps.setString(3, ticketId);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while replying to the ticket\nError: "+e.getMessage());
            return false;
        }
    }
}
