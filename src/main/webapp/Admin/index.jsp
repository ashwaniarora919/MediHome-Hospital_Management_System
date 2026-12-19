<%
if (session.getAttribute("adminObj") == null) {
	response.sendRedirect("../admin_login.jsp");
	return;
}
%>
<%@page import="com.dao.DoctorDAO"%>
<%@page import="com.dao.UserDAO"%>
<%@page import="com.dao.AppointmentDAO"%>
<%@page import="com.db.DBConnect"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Admin dashboard | MediHome</title>
	<%@include file="../Component/allcss.jsp"%>
</head>
<body>
	<%@include file="navbar.jsp"%>
	<%
	DoctorDAO ddao = new DoctorDAO(DBConnect.getConn());
	UserDAO udao = new UserDAO(DBConnect.getConn());
	AppointmentDAO adao = new AppointmentDAO(DBConnect.getConn());
	int doctorCount = ddao.countDoctor();
	int userCount = udao.countUser();
	int appointmentCount = adao.countAppointment();
	%>
	<main class="container py-4 py-md-5">
		<div class="page-heading">
			<span class="auth-kicker">Administration</span>
			<h1 class="mt-2 mb-1">Dashboard</h1>
			<p class="mb-0">A quick overview of your hospital records.</p>
		</div>
		<div class="dashboard-grid">
			<a href="view_doctor.jsp" class="text-decoration-none text-reset"><div class="card dashboard-card"><div class="card-body text-center">
				<div class="dashboard-icon"><i class="fa-solid fa-user-doctor fa-xl"></i></div>
				<h2 class="h6 text-muted">Doctors</h2><p class="dashboard-value mb-0"><%=doctorCount%></p>
			</div></div></a>
			<a href="view_users.jsp" class="text-decoration-none text-reset"><div class="card dashboard-card"><div class="card-body text-center">
				<div class="dashboard-icon"><i class="fa-solid fa-users fa-xl"></i></div>
				<h2 class="h6 text-muted">Patients</h2><p class="dashboard-value mb-0"><%=userCount%></p>
			</div></div></a>
			<a href="view_appointments.jsp" class="text-decoration-none text-reset"><div class="card dashboard-card"><div class="card-body text-center">
				<div class="dashboard-icon"><i class="fa-solid fa-calendar-check fa-xl"></i></div>
				<h2 class="h6 text-muted">Appointments</h2><p class="dashboard-value mb-0"><%=appointmentCount%></p>
			</div></div></a>
		</div>
	</main>
</body>
</html>
