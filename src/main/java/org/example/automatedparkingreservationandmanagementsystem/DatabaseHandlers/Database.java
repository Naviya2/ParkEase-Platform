package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Database {
    private static final String dbURL = "jdbc:mysql://localhost:3306/automated_parking_management_system";
    private static final String User = "root";
    private static final String Password = "";

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(dbURL, User, Password);
            System.out.println("Database Connection Established Successfully !");
            return conn;

        } catch (ClassNotFoundException e) {
            System.out.println("Database Connection Failed !");
        }
        return null;
    }
}
