package org.example.automatedparkingreservationandmanagementsystem.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.automatedparkingreservationandmanagementsystem.DatabaseHandlers.Database;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.sql.*;

@WebServlet(name = "ViewReceipt", urlPatterns = "/view-receipt")
public class ViewReceiptServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String paymentId = request.getParameter("id");

        try (Connection conn = Database.getInstance().getConnection()) {
            String query = "SELECT receipt, receiptMIMEType FROM payment WHERE paymentId = ?";
            PreparedStatement pst = conn.prepareStatement(query);
            pst.setString(1, paymentId);
            ResultSet rs = pst.executeQuery();
            while (rs.next()) {
                Blob receipt = rs.getBlob("receipt");
                String receiptFileType = rs.getString("receiptMIMEType");

                //to show the receipt in separate tab
                response.setContentType(receiptFileType);
                response.setHeader("Content-Disposition", "inline");

                try (InputStream inputStream = receipt.getBinaryStream();
                     OutputStream out = response.getOutputStream()) {

                    byte[] buffer = new byte[4096];
                    int bytesRead;
                    while ((bytesRead = inputStream.read(buffer)) != -1) {
                        out.write(buffer, 0, bytesRead);
                    }
                } catch (SQLException ex) {
                    throw new RuntimeException(ex);
                }
            }

        } catch (SQLException e) {
            System.out.println("Error occurred while getting the receipt !\nError: "+e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
