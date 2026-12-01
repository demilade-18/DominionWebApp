<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Customer Registration</title>
    <style>
        body { background-color: #90EE90; font-family: Arial, sans-serif; }
        .container { width: 600px; margin: 30px auto; }
        .header { text-align: center; font-weight: bold; font-size: 20px; margin-bottom: 20px; }
        .form-table { margin: 0 auto; border-collapse: separate; border-spacing: 10px; }
        .form-table td { text-align: right; font-weight: bold; font-size: 14px;}
        input[type="text"], input[type="password"], input[type="email"], select, textarea { width: 250px; border: 1px solid #777; padding: 3px;}
        .btn { background-color: #e0e0e0; border: 1px solid #777; padding: 5px 15px; cursor: pointer; font-weight: bold;}
    </style>
</head>
<body>
    <div class="container">
        <div class="header">DOMINION BOOKSTORE CUSTOMER REGISTRATION PAGE</div>
        <form action="RegisterServlet" method="post">
            <table class="form-table">
                <tr><td>USERNAME:</td><td><input type="text" name="username" required></td></tr>
                <tr><td>LASTNAME:</td><td><input type="text" name="lastname" required></td></tr>
                <tr><td>ADDRESS:</td><td><textarea name="address" rows="3" required></textarea></td></tr>
                <tr><td>PHONE NUMBER:</td><td><input type="text" name="phone" required></td></tr>
                <tr><td>E-MAIL:</td><td><input type="email" name="email" required></td></tr>
                <tr><td>GENDER:</td><td><select name="gender"><option value="Male">MALE</option><option value="Female">FEMALE</option></select></td></tr>
                <tr><td>PASSWORD:</td><td><input type="password" name="password" required></td></tr>
                <tr><td colspan="2" align="center" style="padding-top: 20px;">
                    <button type="button" class="btn" onclick="window.location.href='index.jsp'">CANCEL</button>
                    <button type="submit" class="btn">REGISTER</button>
                    <button type="button" class="btn" onclick="window.location.href='index.jsp'">PROCEED TO LOGIN>></button>
                </td></tr>
            </table>
        </form>
    </div>
</body>
</html>