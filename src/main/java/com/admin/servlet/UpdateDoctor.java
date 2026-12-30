package com.admin.servlet;

import java.io.IOException;

import com.dao.DoctorDAO;
import com.dao.SpecializationDAO;
import com.db.DBConnect;
import com.entity.Doctor;
import com.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateDoctor")
public class UpdateDoctor extends HttpServlet {

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		if (req.getSession(false) == null || req.getSession(false).getAttribute("adminObj") == null) { resp.sendError(401); return; }

		try {

			int id = Integer.parseInt(req.getParameter("id"));

			String fullName = req.getParameter("fullname");

			String email = req.getParameter("email");

			String password = req.getParameter("password");

			int specializationId;
			try {
				specializationId = Integer.parseInt(req.getParameter("specializationId"));
			} catch (NumberFormatException e) {
				req.getSession().setAttribute("errorMsg", "Please select a valid specialization.");
				resp.sendRedirect("Admin/edit_doctor.jsp?id=" + id);
				return;
			}

			Doctor d = new Doctor();
			var conn = DBConnect.getConn();
			DoctorDAO dao = new DoctorDAO(conn);
			Doctor existing = dao.getDoctorById(id);
			if (existing == null) { resp.sendError(404); return; }
			if (!new SpecializationDAO(conn).isActive(specializationId)) {
				req.getSession().setAttribute("errorMsg", "Please select an active specialization.");
				resp.sendRedirect("Admin/edit_doctor.jsp?id=" + id);
				return;
			}

			d.setId(id);
			d.setFullName(fullName);
			d.setEmail(email);
			d.setPassword(password == null || password.isBlank() ? existing.getPassword() : PasswordUtil.hash(password));
			d.setSpecializationId(specializationId);

			if (!dao.updateDoctor(d)) { req.getSession().setAttribute("errorMsg", "Could not update doctor. Check that the email is unique."); }

			resp.sendRedirect("Admin/view_doctor.jsp");

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
