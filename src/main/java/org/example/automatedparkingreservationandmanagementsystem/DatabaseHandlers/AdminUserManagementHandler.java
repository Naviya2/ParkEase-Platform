package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import org.example.automatedparkingreservationandmanagementsystem.models.User;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;

public class AdminUserManagementHandler {
    public static ArrayList<HashMap<String, String>> getAllUsers(String searchValue) {
        ArrayList<HashMap<String, String>> allUsers = new ArrayList<>();
        String getQuery = "";

        try(Connection conn = Database.getInstance().getConnection()) {
            PreparedStatement pst;
            if (searchValue == null || searchValue.trim().isEmpty()) {
                getQuery = "SELECT * FROM users";
                pst = conn.prepareStatement(getQuery);
            } else {
                getQuery = "SELECT * FROM users WHERE firstName LIKE ? OR lastName LIKE ?";
                pst = conn.prepareStatement(getQuery);
                pst.setString(1, searchValue+'%');
                pst.setString(2, searchValue+'%');
            }

            ResultSet rs = pst.executeQuery();
            while(rs.next()) {
                HashMap<String, String> userDetails = new HashMap<>();
                userDetails.put("userId", rs.getString("userId"));
                userDetails.put("firstName", rs.getString("firstName"));
                userDetails.put("lastName", rs.getString("lastName"));
                userDetails.put("date", rs.getDate("regDate").toString());
                userDetails.put("contactNumber", rs.getString("contactNumber"));
                userDetails.put("email", rs.getString("email"));

                allUsers.add(userDetails);
            }
        } catch(SQLException e) {
            System.out.println("Error occurred while loading users..\nError: "+e.getMessage());
        }

        return allUsers;
    }

    public static boolean addNewUsers(User user) {
        String userId = user.getUserID();
        String firstName = user.getFirstName();
        String lastName = user.getLastName();
        String email = user.getEmail();
        String contactNumber = user.getContactNumber();
        String password = user.getPassword();
        LocalDate date = user.getDate();

        try(Connection conn = Database.getInstance().getConnection()) {
            String query = "INSERT INTO users (userId, firstName, lastName, email, password, contactNumber, regDate) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(query);

            ps.setString(1, userId);
            ps.setString(2, firstName);
            ps.setString(3, lastName);
            ps.setString(4, email);
            ps.setString(5, password);
            ps.setString(6, contactNumber);
            ps.setDate(7, Date.valueOf(date));

            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while adding new user..\nError : "+e.getMessage());
            return false;
        }
    }

    public static boolean editUsers(String userId, String email, String password) {
        try(Connection conn = Database.getInstance().getConnection()) {
            String query = "UPDATE users SET email = ? , password = ? WHERE userId = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);
            ps.setString(3, userId);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while updating user..\nError : " + e.getMessage());
            return false;
        }
    }


    public static boolean deleteUsers(String userId) {
        try(Connection conn = Database.getInstance().getConnection()) {
            String query = "DELETE FROM users WHERE userId = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, userId);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while deleting user..\nError : " + e.getMessage());
            return false;
        }

    }
}
