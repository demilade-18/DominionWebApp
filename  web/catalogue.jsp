<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Catalogue</title>
    <style>
        body { background-color: #90EE90; font-family: Arial, sans-serif; }
        .header { text-align: center; font-weight: bold; font-size: 20px; margin: 20px 0;}
        .layout-table { width: 800px; margin: 0 auto; border-collapse: collapse; }
        .left-box { width: 30%; vertical-align: top; }
        .right-box { width: 70%; vertical-align: top; padding-left: 20px;}
        .book-list { border: 1px solid #777; background-color: white; width: 100%; height: 200px; }
        .details-table { width: 100%; background-color: #a8e6a8; border: 1px solid #777; padding: 10px;}
        .details-table td { padding: 10px; font-weight: bold; }
        .details-input { width: 150px; border: 1px solid #777; padding: 3px; background-color: #e0e0e0;}
        .action-btn { background-color: #008080; color: white; padding: 10px 20px; text-decoration: none; border: 1px solid #000;}
    </style>
</head>
<body>
    <div class="header">DOMINION BOOKSTORE CATALOGUE</div>
    <table class="layout-table">
        <tr>
            <td class="left-box">
                <b>Available Book Titles:</b><br><br>
                <select class="book-list" size="10" style="width: 100%;">
                    <option>Success Buttons</option>
                    <option>Covenant Wealth</option>
                </select>
            </td>
            <td class="right-box">
                <b>Book Details:</b>
                <table class="details-table">
                    <tr><td>AUTHOR:</td><td><input type="text" class="details-input" value="David O. Oyedepo" readonly></td></tr>
                    <tr><td>QUANTITY IN STOCK:</td><td><input type="text" class="details-input" value="1" readonly></td></tr>
                    <tr><td>UNIT PRICE (=N=):</td><td><input type="text" class="details-input" value="500" readonly></td></tr>
                </table>
            </td>
        </tr>
    </table>
    <div style="text-align: center; margin-top: 30px;">
        <a href="order.jsp" class="action-btn">Place Order</a>
        <br><br>
        <a href="index.jsp">Logout</a>
    </div>
</body>
</html>