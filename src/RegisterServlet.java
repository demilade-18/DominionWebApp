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

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String u = request.getParameter("username");
        String p = request.getParameter("password");
        String l = request.getParameter("lastname");
        String a = request.getParameter("address");
        String ph = request.getParameter("phone");
        String em = request.getParameter("email");
        String g = request.getParameter("gender");

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO users (username, password, lastname, address, phone, email, gender, role) VALUES (?, ?, ?, ?, ?, ?, ?, 'customer')";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, u);
            stmt.setString(2, p);
            stmt.setString(3, l);
            stmt.setString(4, a);
            stmt.setString(5, ph);
            stmt.setString(6, em);
            stmt.setString(7, g);
            stmt.executeUpdate();
            response.sendRedirect("index.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Registration Failed: " + e.getMessage());
        }
    }
}