package com.admin.servlet;

import java.io.IOException;

import com.dao.AdminDAO;
import com.db.DBConnect;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminLogin")
public class AdminLogin extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {

			String email = req.getParameter("email");
			String password = req.getParameter("password");

			HttpSession session = req.getSession();
			AdminDAO dao = new AdminDAO(DBConnect.getConn());
			boolean authenticated = dao.ensureConfiguredAdmin() && dao.login(email, password);
			if (authenticated) {
				session.invalidate();
				session = req.getSession(true);
				session.setAttribute("adminObj", Boolean.TRUE);
				session.setAttribute("succMsg", "Admin Login Successfully");
				resp.sendRedirect("Admin/index.jsp");
			} else {

				session.setAttribute("errorMsg", "Invalid Email or Password");

				resp.sendRedirect("admin_login.jsp");
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

}
