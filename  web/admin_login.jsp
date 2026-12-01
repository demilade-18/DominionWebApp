<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Admin Login</title>
    <style>
        body { background-color: #f4f4f4; font-family: Arial, sans-serif; text-align: center; }
        .container { width: 400px; margin: 100px auto; background: #fff; padding: 20px; border: 1px solid #ccc; }
        input { display: block; margin: 10px auto; padding: 5px; width: 80%; }
        .btn { background-color: red; color: white; border: none; padding: 8px 20px; cursor: pointer; border-radius: 5px;}
    </style>
</head>
<body>
    <div class="container">
        <h2 style="background-color: #e0e0e0; padding: 10px; margin-top: 0;">Admin Login</h2>
        <p style="color: #008080;">Enter the manager password and click OK:</p>
        <form action="AdminServlet" method="post">
            <input type="password" name="admin_password" placeholder="Manager Password" required>
            <button type="submit" class="btn">OK</button>
        </form>
        <br>
        <a href="index.jsp">Back to Customer Login</a>
    </div>
</body>
</html>