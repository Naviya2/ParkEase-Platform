package org.example.automatedparkingreservationandmanagementsystem.models;

public class ParkingSlot {
    private String slotID;
    private String slotType;
    private String slotStatus;
    private String slotLocation;
    private double Rate;

    public ParkingSlot() {}

    public ParkingSlot(String slotID, String slotType, String slotStatus, String slotLocation, double rate) {
        this.slotID = slotID;
        this.slotType = slotType;
        this.slotStatus = slotStatus;
        this.slotLocation = slotLocation;
        Rate = rate;
    }

    public String getSlotID() {
        return slotID;
    }

    public void setSlotID(String slotID) {
        this.slotID = slotID;
    }

    public String getSlotType() {
        return slotType;
    }

    public void setSlotType(String slotType) {
        this.slotType = slotType;
    }

    public String getSlotStatus() {
        return slotStatus;
    }

    public void setSlotStatus(String slotStatus) {
        this.slotStatus = slotStatus;
    }

    public String getSlotLocation() {
        return slotLocation;
    }

    public void setSlotLocation(String slotLocation) {
        this.slotLocation = slotLocation;
    }

    public double getRate() {
        return Rate;
    }

    public void setRate(double rate) {
        Rate = rate;
    }
}
