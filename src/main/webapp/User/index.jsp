<%
if (session.getAttribute("userObj") == null) { response.sendRedirect("../user_login.jsp"); return; }
%>
<%@page import="com.entity.User"%>
<%
User user = (User) session.getAttribute("userObj");
if (user == null) { response.sendRedirect("../user_login.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Patient dashboard | MediHome</title>
	<%@include file="../Component/allcss.jsp"%>
</head>
<body>
	<%@include file="navbar.jsp"%>
	<main class="container py-4 py-md-5">
		<div class="page-heading">
			<span class="auth-kicker">Patient portal</span>
			<h1 class="mt-2 mb-1">Welcome, <%=com.util.HtmlUtil.escape(user.getFullName())%></h1>
			<p class="mb-0">Manage your appointments and account details.</p>
		</div>
		<div class="dashboard-grid">
			<div class="card dashboard-card"><div class="card-body">
				<h2 class="h5">Your account</h2><hr>
				<p class="text-muted mb-1">Email address</p>
				<p class="mb-0 fw-semibold"><%=com.util.HtmlUtil.escape(user.getEmail())%></p>
			</div></div>
			<div class="card dashboard-card"><div class="card-body text-center">
				<div class="dashboard-icon"><i class="fa-solid fa-calendar-plus fa-xl"></i></div>
				<h2 class="h5">Book an appointment</h2>
				<p class="text-muted">Choose a doctor and request a visit.</p>
				<a href="../appointment.jsp" class="btn btn-success">Book appointment</a>
			</div></div>
			<div class="card dashboard-card"><div class="card-body text-center">
				<div class="dashboard-icon"><i class="fa-solid fa-calendar-check fa-xl"></i></div>
				<h2 class="h5">Your appointments</h2>
				<p class="text-muted">Check your appointment requests.</p>
				<a href="view_appointment.jsp" class="btn btn-outline-success">View appointments</a>
			</div></div>
		</div>
	</main>
</body>
</html>
