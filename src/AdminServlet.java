package com.dominion;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String password = request.getParameter("admin_password");

        // The admin password is "admin123"
        if ("admin123".equals(password)) {
            response.sendRedirect("admin_dashboard.jsp");
        } else {
            response.getWriter().println("<h3 style='color:red;'>Invalid Password. <a href='admin_login.jsp'>Try Again</a></h3>");
        }
    }
}