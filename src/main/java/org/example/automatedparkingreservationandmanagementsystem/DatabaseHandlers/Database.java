package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Database {
    private static Database instance;

    private static final String URL = "jdbc:mysql://localhost:3306/automated_parking_management_system ";
    private static final String USER = "root";
    private static final String PASSWORD = "";

    private Database() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.out.println("Database Connection Failed !\nError : "+e.getMessage());
        }
    }

    public static Database getInstance() {
        if (instance == null) {
            instance = new Database();
        }
        return instance;
    }

    public Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
