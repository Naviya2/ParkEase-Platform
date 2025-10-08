package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.ReservationHandler;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.ReviewHandler;
import org.example.automatedparkingreservationandmanagementsystem.models.Review;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;

@WebServlet(name = "UserReviews", urlPatterns = "/user-reviews")
public class UserReviewsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        reloadSession(request);
        request.getRequestDispatcher("/UserReviews.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("reviewActionType");
        HttpSession session = request.getSession(false);
        String userId = (String) session.getAttribute("userId");

        if (action.equals("create")) {
            String title = request.getParameter("title");
            String content = request.getParameter("content");
            String slotId = request.getParameter("slotId");
            int rating = Integer.parseInt(request.getParameter("rating"));
            LocalDate date = LocalDate.now();

            Review review = new Review(title, content, userId, slotId, date, rating);
            boolean addReview = ReviewHandler.createReview(review);

            if (addReview) {
                request.setAttribute("successMessage", "Review Created Successfully !");
            } else {
                request.setAttribute("errorMessage", "Review Creation Failed! Try Again...");
            }
        } else if (action.equals("edit")) {
            String reviewId = request.getParameter("reviewId");
            String rating = request.getParameter("rating");
            String content = request.getParameter("content");
            System.out.println(reviewId);

            boolean edited = ReviewHandler.editReview(reviewId, Integer.parseInt(rating), content);

            if (edited) {
                request.setAttribute("successMessage", "Review Edited Successfully !");
            } else {
                request.setAttribute("errorMessage", "Review Not Edited! Try Again...");
            }
        } else if (action.equals("delete")) {
            String reviewId = request.getParameter("reviewId");

            boolean deleted = ReviewHandler.deleteReview(reviewId);

            if (deleted) {
                request.setAttribute("successMessage", "Review Deleted Successfully !");
            } else {
                request.setAttribute("errorMessage", "Review Deletion Failed! Try Again...");
            }
        }

        reloadSession(request);
        request.getRequestDispatcher("/UserReviews.jsp").forward(request,response);
    }

    public static void reloadSession(HttpServletRequest request)  {
        HttpSession session = request.getSession(false);
        String userId = (String) session.getAttribute("userId");
        String firstName = (String) session.getAttribute("firstName");
        String lastName = (String) session.getAttribute("lastName");

        request.setAttribute("firstName", firstName);
        request.setAttribute("lastName", lastName);

        //show the slots of completed bookings
        ArrayList<HashMap<String, String>> userReservations = ReservationHandler.getAllReservations(userId);
        request.setAttribute("userBookings", userReservations);

        //load current user reviews
        ArrayList<HashMap<String, String>> userReviews = ReviewHandler.getCurrentUserReviews(userId);
        request.setAttribute("userReviews", userReviews);

        //load all reviews
        ArrayList<HashMap<String, String>> allReviews = ReviewHandler.getAllReviews();
        request.setAttribute("allReviews", allReviews);
    }
}
