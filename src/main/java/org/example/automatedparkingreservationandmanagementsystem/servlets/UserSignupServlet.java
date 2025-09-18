package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.RegistrationHandler;
import org.example.automatedparkingreservationandmanagementsystem.models.User;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet(name = "UserSignup", urlPatterns = "/user-signup")
public class UserSignupServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        getServletContext().getRequestDispatcher("/UserSignup.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String contactNumber = request.getParameter("phoneNumber");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        LocalDate date = LocalDate.now();


        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match !");
            request.setAttribute("firstName", firstName);
            request.setAttribute("lastName", lastName);
            request.setAttribute("email", email);
            request.setAttribute("phoneNumber", contactNumber);
            request.getRequestDispatcher("/UserSignup.jsp").forward(request, response);
        }

        User user = new User(firstName, lastName, email, password, contactNumber, date);

        boolean isAccCreated = RegistrationHandler.userRegistrationHandler(user);

        if (isAccCreated) {
            request.getRequestDispatcher("/UserLogin.jsp").forward(request, response);
        }
    }
}
