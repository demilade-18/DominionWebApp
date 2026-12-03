package com.dominion;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // 1. The URL uses the Railway Internal Host, port 3306, and the database name 'railway'
    private static final String URL = "jdbc:mysql://mysql.railway.internal:3306/railway?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";

    // 2. The username for Railway MySQL is usually 'root'
    private static final String USER = "root";

    // 3. Paste your exact Railway MYSQL_ROOT_PASSWORD here.
    // MAKE SURE there are no extra spaces before or after the quotes.
    private static final String PASSWORD = "WUMLTZChboFxpxMXLkdkHeUmZQuPsBdj";

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}