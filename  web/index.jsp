<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Dominion BookStore</title>
    <style>
        body { background-color: #90EE90; font-family: "Times New Roman", Times, serif; }
        .main-table { width: 80%; margin: 50px auto; border: 2px solid #008080; background-color: #a8e6a8; }
        .header { background-color: #008080; color: white; text-align: center; padding: 10px; font-size: 24px; font-weight: bold;}
        .content { padding: 20px; text-align: center; }
        .form-table { margin: 0 auto; }
        .form-table td { padding: 5px; }
        input[type="text"], input[type="password"] { width: 200px; border: 1px solid #777; }
        .btn { background-color: #ff0000; color: white; border: none; padding: 5px 15px; cursor: pointer; font-weight: bold;}
    </style>
</head>
<body>
    <div class="main-table">
        <div class="header">Welcome to Dominion BookStore</div>
        <div class="content">
            <p>If you are a new user please register otherwise proceed to login</p>
            <form action="LoginServlet" method="post">
                <table class="form-table">
                    <tr><td align="right">Username:</td><td><input type="text" name="username" required></td></tr>
                    <tr><td align="right">Password:</td><td><input type="password" name="password" required></td></tr>
                    <tr><td colspan="2" align="center" style="padding-top: 10px;"><button type="submit" class="btn">Login</button></td></tr>
                </table>
            </form>
            <br>
            <a href="admin_login.jsp" style="font-size: 14px;">Administrator>></a>
            <br><br>
            <a href="register.jsp" style="font-size: 14px;">New User? Register Here</a>
            <hr>
            <p style="font-size: 12px; color: #008080;">Designed by Imagination</p>
        </div>
    </div>
</body>
</html>