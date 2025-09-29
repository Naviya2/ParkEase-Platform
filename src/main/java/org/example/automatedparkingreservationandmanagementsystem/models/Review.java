package org.example.automatedparkingreservationandmanagementsystem.models;

import java.time.LocalDate;
import java.util.UUID;

public class Review {
    private String reviewId;
    private String reviewTitle;
    private String reviewContent;
    private String reviewCreatedUser;
    private String slotId;
    private LocalDate date;
    private int rating;

    public Review() {}

    public Review(String reviewTitle, String reviewContent, String reviewCreatedUser, String slotId, LocalDate date, int rating) {
        this.reviewId = generateReviewId();
        this.reviewTitle = reviewTitle;
        this.reviewContent = reviewContent;
        this.reviewCreatedUser = reviewCreatedUser;
        this.slotId = slotId;
        this.date = date;
        this.rating = rating;
    }

    public String getReviewId() {
        return reviewId;
    }

    public void setReviewId(String reviewId) {
        this.reviewId = reviewId;
    }

    public String getReviewTitle() {
        return reviewTitle;
    }

    public void setReviewTitle(String reviewTitle) {
        this.reviewTitle = reviewTitle;
    }

    public String getReviewContent() {
        return reviewContent;
    }

    public void setReviewContent(String reviewContent) {
        this.reviewContent = reviewContent;
    }

    public String getReviewCreatedUser() {
        return reviewCreatedUser;
    }

    public void setReviewCreatedUser(String reviewCreatedUser) {
        this.reviewCreatedUser = reviewCreatedUser;
    }

    public String getSlotId() {
        return slotId;
    }

    public void setSlotId(String slotId) {
        this.slotId = slotId;
    }

    public LocalDate getDate() {
        return date;
    }

    public void setDate(LocalDate date) {
        this.date = date;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String generateReviewId() {
        return "Review - "+ UUID.randomUUID().toString().substring(0, 8).toUpperCase();
    }
}
