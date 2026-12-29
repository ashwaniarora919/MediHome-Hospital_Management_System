package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.util.PasswordUtil;

public class AdminDAO {

	private final Connection conn;

	public AdminDAO(Connection conn) {
		this.conn = conn;
	}

	/** Creates the first admin from deployment environment settings, if no admin exists yet. */
	public boolean ensureConfiguredAdmin() {
		if (conn == null) return false;

		try (PreparedStatement check = conn.prepareStatement("select id from admin limit 1");
				ResultSet rs = check.executeQuery()) {
			if (rs.next()) return true;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}

		String email = System.getenv("MEDIHOME_ADMIN_EMAIL");
		String password = System.getenv("MEDIHOME_ADMIN_PASSWORD");
		if (email == null || email.isBlank() || password == null || password.isBlank()) return false;

		try (PreparedStatement insert = conn.prepareStatement("insert into admin(email,password) values(?,?)")) {
			insert.setString(1, email.trim());
			insert.setString(2, PasswordUtil.hash(password));
			return insert.executeUpdate() == 1;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	public boolean login(String email, String password) {
		if (conn == null || email == null || password == null) return false;

		try (PreparedStatement ps = conn.prepareStatement("select password from admin where email=?")) {
			ps.setString(1, email.trim());
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next() && PasswordUtil.verify(password, rs.getString("password"));
			}
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
}
