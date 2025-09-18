package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.LoginHandler;
import org.example.automatedparkingreservationandmanagementsystem.models.User;

import java.io.IOException;

@WebServlet(name="UserLogin", urlPatterns = "/user-login")
public class UserLoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        getServletContext().getRequestDispatcher("/UserLogin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = LoginHandler.userLoginHandler(email, password);

        if (user != null) {
            String userId = user.getUserID();
            String firstName = user.getFirstName();
            String lastName = user.getLastName();
            HttpSession session = request.getSession();
            session.setAttribute("userId", userId);
            session.setAttribute("firstName", firstName);
            session.setAttribute("lastName", lastName);

            response.sendRedirect("user-dashboard");
        } else {
            request.setAttribute("error", "Login Failed !! Email or Password is Incorrect.");
            request.getRequestDispatcher("/UserLogin.jsp").forward(request, response);
        }
    }

}
