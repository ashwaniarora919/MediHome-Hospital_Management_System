package com.admin.servlet;

import java.io.IOException;

import com.dao.DoctorDAO;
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

			String specialist = req.getParameter("specialist");

			Doctor d = new Doctor();
			DoctorDAO dao = new DoctorDAO(DBConnect.getConn());
			Doctor existing = dao.getDoctorById(id);
			if (existing == null) { resp.sendError(404); return; }

			d.setId(id);
			d.setFullName(fullName);
			d.setEmail(email);
			d.setPassword(password == null || password.isBlank() ? existing.getPassword() : PasswordUtil.hash(password));
			d.setSpecialist(specialist);

			if (!dao.updateDoctor(d)) { req.getSession().setAttribute("errorMsg", "Could not update doctor. Check that the email is unique."); }

			resp.sendRedirect("Admin/view_doctor.jsp");

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
