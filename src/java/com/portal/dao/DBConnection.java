package com.portal.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * DBConnection.java
 * Utility class to create and return a MySQL database connection.
 */
public class DBConnection {

    // -------------------------------------------------------
    // Database configuration – change these to match your setup
    // -------------------------------------------------------
    private static final String URL      = "jdbc:mysql://localhost:3306/campus_portal";
    private static final String USER     = "root";   // your MySQL username
    private static final String PASSWORD = "Rajat@2404";        // your MySQL password

    /**
     * Returns a live JDBC Connection to campus_portal.
     */
    public static Connection getConnection() throws SQLException {
        try {
            // Load the MySQL JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found. "
                    + "Add mysql-connector-java.jar to your project libraries.", e);
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
