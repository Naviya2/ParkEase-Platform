package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;

public class AdminDashboardHandler {
    public static HashMap<String, Object> getStats() {

        try (Connection conn = Database.getInstance().getConnection()) {
            HashMap<String, Object> stats = new HashMap<>();

            String countUsersQuery = "SELECT COUNT(*) FROM users";
            String countReservationsQuery = "SELECT COUNT(*) FROM booking";
            String countActiveReservationsQuery = "SELECT COUNT(*) FROM booking WHERE status = ?";
            String sumOfIncome = "SELECT SUM(amount) FROM payment";

            PreparedStatement ps1 = conn.prepareStatement(countUsersQuery);
            PreparedStatement ps2 = conn.prepareStatement(countReservationsQuery);

            PreparedStatement ps3 = conn.prepareStatement(countActiveReservationsQuery);
            ps3.setString(1, "Active");

            PreparedStatement ps4 = conn.prepareStatement(sumOfIncome);

            ResultSet rs1 = ps1.executeQuery();
            ResultSet rs2 = ps2.executeQuery();
            ResultSet rs3 = ps3.executeQuery();
            ResultSet rs4 = ps4.executeQuery();


            if (rs1.next()) {
                stats.put("totalUsers", rs1.getInt(1));
            }

            if (rs2.next()) {
                stats.put("totalReservations", rs2.getInt(1));
            }

            if (rs3.next()) {
                stats.put("activeReservations", rs3.getInt(1));
            }

            if (rs4.next()) {
                stats.put("totalRevenue", rs4.getDouble(1));
            }

            return stats;

        } catch (SQLException e) {
            System.out.println("Error occurred while getting stats..\nError: "+e.getMessage());
        }
        return null;
    }

    public static ArrayList<HashMap<String, String>> getRecentUsers() {
        ArrayList<HashMap<String, String>> recentUsers = new ArrayList<>();


        try(Connection conn = Database.getInstance().getConnection()) {
            String getQuery = "SELECT * FROM users ORDER BY regDate DESC";
            PreparedStatement ps = conn.prepareStatement(getQuery);

            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                HashMap<String, String> userDetails = new HashMap<>();
                userDetails.put("userId", rs.getString("userId"));
                userDetails.put("firstName", rs.getString("firstName"));
                userDetails.put("lastName", rs.getString("lastName"));
                userDetails.put("date", rs.getDate("regDate").toString());
                userDetails.put("contactNumber", rs.getString("contactNumber"));
                userDetails.put("email", rs.getString("email"));

               recentUsers.add(userDetails);
            }
        } catch(SQLException e) {
            System.out.println("Error occurred while loading recent users..\nError: "+e.getMessage());
        }

        return recentUsers;
    }
}
