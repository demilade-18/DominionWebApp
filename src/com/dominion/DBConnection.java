package com.dominion; // Keep this if you are using a package

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // Converted from your Railway screenshot
    private static final String URL = "jdbc:mysql://mysql.railway.internal:3306/railway?useSSL=false&allowPublicKeyRetrieval=true";

    // From your screenshot
    private static final String USER = "root";

    // From your screenshot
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