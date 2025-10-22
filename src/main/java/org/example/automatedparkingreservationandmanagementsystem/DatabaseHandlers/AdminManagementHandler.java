package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import org.example.automatedparkingreservationandmanagementsystem.models.Admin;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;

public class AdminManagementHandler {
    public static ArrayList<HashMap<String, String>> getAllAdmins(String searchValue) {
        ArrayList<HashMap<String, String>> allAdmins = new ArrayList<>();
        String getQuery = "";

        try(Connection conn = Database.getInstance().getConnection()) {
            PreparedStatement pst;
            if (searchValue == null || searchValue.trim().isEmpty()) {
                getQuery = "SELECT * FROM admins";
                pst = conn.prepareStatement(getQuery);
            } else {
                getQuery = "SELECT * FROM admins WHERE firstName LIKE ? OR lastName LIKE ?";
                pst = conn.prepareStatement(getQuery);
                pst.setString(1, searchValue+'%');
                pst.setString(2, searchValue+'%');
            }

            ResultSet rs = pst.executeQuery();
            while(rs.next()) {
                HashMap<String, String> adminDetails = new HashMap<>();
                adminDetails.put("adminId", rs.getString("adminId"));
                adminDetails.put("firstName", rs.getString("firstName"));
                adminDetails.put("lastName", rs.getString("lastName"));
                adminDetails.put("date", rs.getDate("regDate").toString());
                adminDetails.put("contactNumber", rs.getString("contactNumber"));
                adminDetails.put("email", rs.getString("email"));
                adminDetails.put("role", rs.getString("role"));

                allAdmins.add(adminDetails);
            }
        } catch(SQLException e) {
            System.out.println("Error occurred while loading admins..\nError: "+e.getMessage());
        }

        return allAdmins;
    }

    public static boolean addNewAdmin(Admin admin) {
        String adminId = admin.getUserID();
        String firstName = admin.getFirstName();
        String lastName = admin.getLastName();
        String email = admin.getEmail();
        String contactNumber = admin.getContactNumber();
        String password = admin.getPassword();
        String role = admin.getRole();
        LocalDate date = admin.getDate();

        try(Connection conn = Database.getInstance().getConnection()) {
            String query = "INSERT INTO admins (adminId, firstName, lastName, email, password, contactNumber, role, regDate) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(query);

            ps.setString(1, adminId);
            ps.setString(2, firstName);
            ps.setString(3, lastName);
            ps.setString(4, email);
            ps.setString(5, password);
            ps.setString(6, contactNumber);
            ps.setString(7, role);
            ps.setDate(8, Date.valueOf(date));

            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while adding new admin..\nError : "+e.getMessage());
            return false;
        }
    }

    public static boolean editAdmins(String adminId, String role) {
        try(Connection conn = Database.getInstance().getConnection()) {
            String query = "UPDATE admins SET role = ? WHERE adminId = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, role);
            ps.setString(2, adminId);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while updating admin..\nError : " + e.getMessage());
            return false;
        }
    }


    public static boolean deleteAdmins(String adminId) {
        try (Connection conn = Database.getInstance().getConnection()) {
            String query = "DELETE FROM admins WHERE adminId = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, adminId);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while deleting admin..\nError : " + e.getMessage());
            return false;
        }
    }
}
