<%
if (session.getAttribute("docObj") == null) {
	response.sendRedirect("../doctor_login.jsp");
	return;
}
%>
<%@page import="com.entity.Doctor"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
Doctor d = (Doctor) session.getAttribute("docObj");
if (d == null) { response.sendRedirect("../doctor_login.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Doctor dashboard | MediHome</title>
	<%@include file="../Component/allcss.jsp"%>
</head>
<body>
	<%@include file="navbar.jsp"%>
	<main class="container py-4 py-md-5">
		<div class="page-heading">
			<span class="auth-kicker">Doctor workspace</span>
			<h1 class="mt-2 mb-1">Welcome, Dr. <%=com.util.HtmlUtil.escape(d.getFullName())%></h1>
			<p class="mb-0">Specialization: <strong><%=com.util.HtmlUtil.escape(d.getSpecializationName())%></strong></p>
		</div>
		<div class="dashboard-grid">
			<a href="patient.jsp" class="text-decoration-none text-reset"><div class="card dashboard-card text-center"><div class="card-body">
				<div class="dashboard-icon"><i class="fa-solid fa-calendar-check fa-xl"></i></div>
				<h2 class="h5 mt-3">Appointments</h2><p class="text-muted mb-0">Review your patient appointments</p>
			</div></div></a>
			<div class="card dashboard-card text-center"><div class="card-body">
				<div class="dashboard-icon"><i class="fa-solid fa-user-doctor fa-xl"></i></div>
				<h2 class="h5 mt-3">Your profile</h2><p class="text-muted mb-0"><%=com.util.HtmlUtil.escape(d.getFullName())%></p>
			</div></div>
			<div class="card dashboard-card text-center"><div class="card-body">
				<div class="dashboard-icon"><i class="fa-solid fa-stethoscope fa-xl"></i></div>
				<h2 class="h5 mt-3">Specialization</h2><p class="text-muted mb-0"><%=com.util.HtmlUtil.escape(d.getSpecializationName())%></p>
			</div></div>
		</div>
	</main>
</body>
</html>
