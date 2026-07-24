package com.voting.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // ── CHANGE PASSWORD BELOW TO YOUR MYSQL PASSWORD ──
    private static final String URL  = "jdbc:mysql://localhost:3306/voting_system?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static final String USER = "root";
    private static final String PASS = "root";   // ← your MySQL password here

    private DBConnection() {}

    public static Connection getConnection() throws SQLException {
        try { Class.forName("com.mysql.cj.jdbc.Driver"); }
        catch (ClassNotFoundException e) { throw new SQLException("Driver not found", e); }
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
