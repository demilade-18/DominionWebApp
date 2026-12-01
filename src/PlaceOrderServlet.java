package com.dominion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.dominion.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String user = (String) session.getAttribute("user");

        String address = request.getParameter("address");
        String items = request.getParameter("book_title"); // Simplified for now
        String totalCost = request.getParameter("total_cost");

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO orders (username, address, items, total_cost) VALUES (?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, user);
            stmt.setString(2, address);
            stmt.setString(3, items);
            stmt.setDouble(4, Double.parseDouble(totalCost));
            stmt.executeUpdate();

            response.sendRedirect("catalogue.jsp"); // Go back to catalogue after paying
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Order Error: " + e.getMessage());
        }
    }
}