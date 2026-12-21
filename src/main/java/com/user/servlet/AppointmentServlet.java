package com.user.servlet;

import java.io.IOException;
import java.time.LocalDate;
import java.time.ZoneId;
import java.time.format.DateTimeParseException;

import com.dao.AppointmentDAO;
import com.db.DBConnect;
import com.entity.Appointment;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/appointment")
public class AppointmentServlet extends HttpServlet {

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		try {

			HttpSession session = req.getSession(false);
			com.entity.User loggedIn = session == null ? null : (com.entity.User) session.getAttribute("userObj");
			if (loggedIn == null) { resp.sendRedirect("user_login.jsp"); return; }

			int doctorId = Integer.parseInt(req.getParameter("doctorId"));

			String fullName = req.getParameter("fullName");

			String gender = req.getParameter("gender");

			String age = req.getParameter("age");

			String appointDate = req.getParameter("appointmentDate");
			LocalDate date;
			try { date = LocalDate.parse(appointDate); }
			catch (DateTimeParseException | NullPointerException ex) {
				session.setAttribute("errorMsg", "Please select a valid appointment date.");
				resp.sendRedirect("appointment.jsp"); return;
			}
			if (date.isBefore(LocalDate.now(ZoneId.of("Asia/Kolkata")))) {
				session.setAttribute("errorMsg", "Appointments cannot be booked for past dates.");
				resp.sendRedirect("appointment.jsp"); return;
			}

			String email = req.getParameter("email");

			String phone = req.getParameter("phone");

			String diseases = req.getParameter("diseases");

			String address = req.getParameter("address");

			Appointment ap = new Appointment();

			ap.setUserId(loggedIn.getId());
			ap.setDoctorId(doctorId);
			ap.setFullName(fullName);
			ap.setGender(gender);
			ap.setAge(age);
			ap.setAppointmentDate(appointDate);
			ap.setEmail(email);
			ap.setPhone(phone);
			ap.setDiseases(diseases);
			ap.setAddress(address);

			AppointmentDAO dao = new AppointmentDAO(DBConnect.getConn());

			if (dao.addAppointment(ap)) {

				session.setAttribute("succMsg", "Appointment Booked Successfully");

			} else {

				session.setAttribute("errorMsg", "Something Went Wrong");
			}

			resp.sendRedirect("appointment.jsp");

		} catch (Exception e) {
			resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid appointment request.");
		}
	}
}
