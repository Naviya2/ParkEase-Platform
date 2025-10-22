package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import org.example.automatedparkingreservationandmanagementsystem.models.Admin;
import org.example.automatedparkingreservationandmanagementsystem.models.User;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class LoginHandler {
    public static User userLoginHandler(String email, String password) {
        String loginQuery = "SELECT userId, firstName, lastName FROM users WHERE email = ? AND password = ?";

        try (Connection conn = Database.getInstance().getConnection();
             PreparedStatement pst = conn.prepareStatement(loginQuery)) {

            pst.setString(1, email);
            pst.setString(2, password);

            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setUserID(rs.getString("userId"));
                    user.setFirstName(rs.getString("firstName"));
                    user.setLastName(rs.getString("lastName"));
                    return user;
                }
            }
        } catch (SQLException e) {
            System.out.println("Error : " + e.getMessage());
        }
        return null;
    }

    public static Admin adminLoginHandler(String email, String password, String role) {
        String loginQuery = "SELECT adminId, firstName, lastName, role FROM admins WHERE email = ? AND password = ? AND role = ?";

        try (Connection conn = Database.getInstance().getConnection();
             PreparedStatement pst = conn.prepareStatement(loginQuery)) {

            pst.setString(1, email);
            pst.setString(2, password);
            pst.setString(3, role);

            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    Admin admin = new Admin();
                    admin.setUserID(rs.getString("adminId"));
                    admin.setFirstName(rs.getString("firstName"));
                    admin.setLastName(rs.getString("lastName"));
                    admin.setRole(rs.getString("role"));
                    return admin;
                }
            }
        } catch (SQLException e) {
            System.out.println("Error : " + e.getMessage());
        }
        return null;
    }
}
