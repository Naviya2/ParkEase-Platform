package org.example.automatedparkingreservationandmanagementsystem.models;

import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.GetCount;

import java.time.LocalDate;
import java.util.UUID;

public class Admin extends User {
    private String role;

    public Admin() {}

    public Admin(String firstName, String lastName, String email, String password, String contactNumber, LocalDate date, String role) {
        super(firstName, lastName, email, password, contactNumber, date);
        super.userID =
        this.role = role;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    @Override
    public String generateUserID() {
        return "ADM-"+ UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }

}
