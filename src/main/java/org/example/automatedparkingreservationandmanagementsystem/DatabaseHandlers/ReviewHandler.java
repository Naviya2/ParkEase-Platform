package org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers;

import org.example.automatedparkingreservationandmanagementsystem.models.Review;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;

public class ReviewHandler {
    public static boolean createReview(Review review) {
        String reviewId = review.getReviewId();
        String title = review.getReviewTitle();
        String content = review.getReviewContent();
        String userId = review.getReviewCreatedUser();
        String slotId = review.getSlotId();
        LocalDate date = review.getDate();
        int rating = review.getRating();

        try (Connection conn = Database.getInstance().getConnection()){
            String insertQuery = "INSERT INTO feedback(feedbackId, feedbackTitle, submittedUser, slotId, description, submittedDate, rating) VALUES(?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = conn.prepareStatement(insertQuery);

            pst.setString(1, reviewId);
            pst.setString(2, title);
            pst.setString(3, userId);

            if (slotId != null) {
                pst.setString(4, slotId);
            }
            pst.setString(5, content);
            pst.setDate(6, Date.valueOf(date));
            pst.setInt(7, rating);

            pst.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.out.println("Error occurred while creating review.. \nError: "+e.getMessage());
            return false;
        }
    }

    public static ArrayList<HashMap<String, String>> getCurrentUserReviews(String userId) {
        ArrayList<HashMap<String, String>> currentUserReviews = new ArrayList<>();

        try(Connection conn = Database.getInstance().getConnection()) {
            String getQuery = "SELECT * FROM feedback WHERE submittedUser = ?";
            PreparedStatement pst = conn.prepareStatement(getQuery);
            pst.setString(1, userId);

            ResultSet rs = pst.executeQuery();
            while(rs.next()) {
                HashMap<String, String> reviewDetails = new HashMap<>();
                reviewDetails.put("reviewId", rs.getString("feedbackId"));
                reviewDetails.put("title", rs.getString("feedbackTitle"));
                reviewDetails.put("userId", rs.getString("submittedUser"));
                reviewDetails.put("slotId", rs.getString("slotId"));
                reviewDetails.put("content", rs.getString("description"));
                reviewDetails.put("date", rs.getDate("submittedDate").toString());
                reviewDetails.put("rating", String.valueOf(rs.getInt("rating")));


                currentUserReviews.add(reviewDetails);
            }
        } catch(SQLException e) {
            System.out.println("Error occurred while loading reservations..\nError: "+e.getMessage());
        }

        return currentUserReviews;
    }

    public static ArrayList<HashMap<String, String>> getAllReviews() {
        ArrayList<HashMap<String, String>> allReviews = new ArrayList<>();

        try(Connection conn = Database.getInstance().getConnection()) {
            String getQuery = "SELECT * FROM feedback";
            PreparedStatement pst = conn.prepareStatement(getQuery);
            ResultSet rs = pst.executeQuery();

            while(rs.next()) {
                HashMap<String, String> reviewDetails = new HashMap<>();
                reviewDetails.put("reviewId", rs.getString("feedbackId"));
                reviewDetails.put("title", rs.getString("feedbackTitle"));
                reviewDetails.put("userId", rs.getString("submittedUser"));
                reviewDetails.put("slotId", rs.getString("slotId"));
                reviewDetails.put("content", rs.getString("description"));
                reviewDetails.put("date", rs.getDate("submittedDate").toString());
                reviewDetails.put("rating", String.valueOf(rs.getInt("rating")));


                allReviews.add(reviewDetails);
            }
        } catch(SQLException e) {
            System.out.println("Error occurred while loading reservations..\nError: "+e.getMessage());
        }

        return allReviews;
    }

    public static boolean editReview(String reviewId, int rating, String content) {
        try (Connection conn = Database.getInstance().getConnection()) {
            String updateQuery = "UPDATE feedback SET rating = ?, description = ? WHERE feedbackId = ?";
            PreparedStatement ps = conn.prepareStatement(updateQuery);
            ps.setInt(1, rating);
            ps.setString(2, content);
            ps.setString(3, reviewId);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("Error occurred while editing the review..\nError: "+e.getMessage());
            return false;
        }
    }

    public static boolean deleteReview(String reviewId) {
        try (Connection conn = Database.getInstance().getConnection()) {
            String deleteQuery = "DELETE FROM feedback WHERE feedbackId = ?";
            PreparedStatement ps = conn.prepareStatement(deleteQuery);
            ps.setString(1, reviewId);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("Error occurred while deleting review..\nError: "+e.getMessage());
            return false;
        }
    }

    public static HashMap<String, Object> reviewStats() {
        HashMap<String, Object> stats = new HashMap<>();

        try(Connection conn = Database.getInstance().getConnection()) {
            String query = "SELECT COUNT(*) AS reviewsCount, SUM(rating) AS sumRate FROM feedback";
            PreparedStatement ps = conn.prepareStatement(query);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                stats.put("totalReviews", rs.getInt("reviewsCount"));
                int rating = rs.getInt("sumRate");
                double average = (double) rating / rs.getInt("reviewsCount");
                stats.put("averageRating", average);
            }

            String query2 = "SELECT COUNT(*) FROM feedback  WHERE rating = ?";
            PreparedStatement ps2 = conn.prepareStatement(query2);
            ps2.setInt(1, 5);
            ResultSet rs2 = ps2.executeQuery();
            if (rs2.next()) {
                stats.put("fiveStarReviews", rs2.getInt(1));
            }
        } catch (SQLException e) {
            System.out.println("Error occurred while getting review stats \nError: "+e.getMessage());
        }
        return stats;
    }
}
