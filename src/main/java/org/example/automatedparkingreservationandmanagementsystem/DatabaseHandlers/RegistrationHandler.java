package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import org.example.automatedparkingreservationandmanagementsystem.models.Admin;
import org.example.automatedparkingreservationandmanagementsystem.models.User;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.time.LocalDate;

public class RegistrationHandler {
    public static boolean userRegistrationHandler(User user) {
        boolean isRegistrationSuccessful = false;
        String userId = user.getUserID();
        String firstName = user.getFirstName();
        String lastName = user.getLastName();
        String email = user.getEmail();
        String password = user.getPassword();
        String contactNumber = user.getContactNumber();
        LocalDate registrationDate = user.getDate();

        try(Connection conn = Database.getInstance().getConnection()) {
            String registrationQuery = "INSERT INTO users (userId, firstName, lastName, email, password, contactNumber, regDate) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = conn.prepareStatement(registrationQuery);
            pst.setString(1, userId);
            pst.setString(2, firstName);
            pst.setString(3, lastName);
            pst.setString(4, email);
            pst.setString(5, password);
            pst.setString(6, contactNumber);
            pst.setDate(7, Date.valueOf(registrationDate.toString()));
            pst.executeUpdate();
            isRegistrationSuccessful = true;

        } catch (SQLException e) {
            System.out.println("Error : "+e.getMessage());
        }

        return isRegistrationSuccessful;
    }

    public static boolean adminRegistrationHandler(Admin admin) {
        boolean isRegistrationSuccessful = false;
        String userId = admin.getUserID();
        String firstName = admin.getFirstName();
        String lastName = admin.getLastName();
        String email = admin.getEmail();
        String password = admin.getPassword();
        String contactNumber = admin.getContactNumber();
        String role = admin.getRole();
        LocalDate registrationDate = admin.getDate();

        try(Connection conn = Database.getInstance().getConnection()) {
            String registrationQuery = "INSERT INTO admins (adminId, firstName, lastName, email, password, contactNumber, role, regDate) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = conn.prepareStatement(registrationQuery);
            pst.setString(1, userId);
            pst.setString(2, firstName);
            pst.setString(3, lastName);
            pst.setString(4, email);
            pst.setString(5, password);
            pst.setString(6, contactNumber);
            pst.setString(7, role);
            pst.setDate(8, Date.valueOf(registrationDate.toString()));
            pst.executeUpdate();
            isRegistrationSuccessful = true;

        } catch (SQLException e) {
            System.out.println("Error : "+e.getMessage());
        }

        return isRegistrationSuccessful;
    }
}
