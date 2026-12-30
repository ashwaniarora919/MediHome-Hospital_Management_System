package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.Specialization;

public class SpecializationDAO {

	private final Connection conn;

	public SpecializationDAO(Connection conn) {
		this.conn = conn;
	}

	public List<Specialization> getActiveSpecializations() {
		List<Specialization> list = new ArrayList<>();
		String sql = "select id, name from specialization where is_active=true order by name";

		try (PreparedStatement ps = conn.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				Specialization specialization = new Specialization();
				specialization.setId(rs.getInt("id"));
				specialization.setName(rs.getString("name"));
				list.add(specialization);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	public boolean isActive(int id) {
		String sql = "select 1 from specialization where id=? and is_active=true";

		try (PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next();
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}
}
