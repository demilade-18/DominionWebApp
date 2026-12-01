<%@ page import="com.dominion.DBConnection" %>
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Manager View Order Page</title>
    <style>
        body { font-family: sans-serif; background-color: #e0f7fa; }
        table { width: 90%; margin: 20px auto; border-collapse: collapse; background-color: white;}
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; font-size: 14px;}
        th { background-color: #333; color: white; }
        .header { background-color: #008080; color: white; padding: 15px; text-align: center; font-size: 24px; }
        .instruction { background-color: #ffeb3b; padding: 10px; text-align: center; font-weight: bold; }
    </style>
</head>
<body>
    <div class="header">Dominion Bookstore Manager View Order Page</div>
    <div class="instruction">Click the View Order button to see the various orders made by customers</div>
    <div style="padding: 10px;"><button onclick="window.location.href='index.jsp'">LOGOUT</button></div>
    <table>
        <tr>
            <th>USERNAME</th><th>DATE</th><th>ADDRESS</th><th>ITEMS</th><th>COST</th>
        </tr>
        <%
            try (Connection conn = DBConnection.getConnection();
                 Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT * FROM orders")) {
                while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getString("username") %></td>
            <td><%= rs.getTimestamp("order_date") %></td>
            <td><%= rs.getString("address") %></td>
            <td><%= rs.getString("items").replace("\n", " | ") %></td>
            <td>=N=<%= rs.getDouble("total_cost") %></td>
        </tr>
        <%
                }
            } catch(Exception e) {
                out.println("<tr><td colspan='5'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>
</body>
</html>