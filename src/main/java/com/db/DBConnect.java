package com.db;

import java.sql.Connection;
import java.sql.DriverManager;
// import java.sql.Statement;

public class DBConnect {
	private static Connection c;
	private static final String DB_URL = "jdbc:mysql://gateway01.ap-southeast-1.prod.aws.tidbcloud.com:4000/medihome?sslMode=VERIFY_IDENTITY";
	private static final String DB_USER = "Tyir3qP7G4xk2HA.root";

	public static Connection getConn() {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");

			String password = System.getenv("DB_PASSWORD");

			if (password == null || password.isBlank()) {
				System.err.println("[DBConnect] Missing DB_PASSWORD environment variable");
				return null;
			}

			c = DriverManager.getConnection(DB_URL, DB_USER, password);
			System.out.println("[DBConnect] Database connection established");

		} catch (Exception e) {
			System.err.println("[DBConnect] Connection failed: " + e.getMessage());
			e.printStackTrace();
		}
		return c;
	}
}