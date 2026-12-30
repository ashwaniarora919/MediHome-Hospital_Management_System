<%@page import="java.util.List"%>
<%@page import="com.entity.Doctor"%>
<%@page import="com.dao.DoctorDAO"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.entity.User"%>

<%
User user = (User) session.getAttribute("userObj");

if (user == null) {
	response.sendRedirect("user_login.jsp");
	return;
}
%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Book Appointment</title>

<%@include file="Component/allcss.jsp"%>

</head>
<body>

	<%@include file="User/navbar.jsp"%>

	<main class="container py-4 py-md-5">
		<div class="page-heading text-center">
			<span class="auth-kicker">Patient portal</span>
			<h1 class="mt-2 mb-1">Book an appointment</h1>
			<p class="mb-0">Share a few details and select the doctor you would like to see.</p>
		</div>

		<div class="row justify-content-center">

			<div class="col-12 col-md-10 col-lg-8 col-xl-7">

				<div class="card">

					<div class="card-body">

						<p class="fs-3 text-center fw-semibold mb-4">Appointment details</p>

						<form action="appointment" method="post">

							<%
							if (session.getAttribute("succMsg") != null) {
							%>

							<div class="alert alert-success" role="alert">
								<%=session.getAttribute("succMsg")%>
							</div>

							<%
							session.removeAttribute("succMsg");
							}
							%>

							<%
							if (session.getAttribute("errorMsg") != null) {
							%>

							<div class="alert alert-danger" role="alert">
								<%=session.getAttribute("errorMsg")%>
							</div>

							<%
							session.removeAttribute("errorMsg");
							}
							%>

							<div class="row g-3">

								<div class="col-12 col-md-6">

									<label class="form-label">Full Name</label> <input type="text"
										class="form-control" name="fullName" required>

								</div>

								<div class="col-12 col-md-6">

									<label class="form-label">Gender</label> <select class="form-select"
										name="gender" required>

										<option value="">--Select--</option>

										<option>Male</option>

										<option>Female</option>

									</select>

								</div>

							</div>

							<div class="row g-3 mt-1">

								<div class="col-12 col-md-6">

									<label class="form-label">Age</label> <input type="text" class="form-control"
										name="age" required>

								</div>

								<div class="col-12 col-md-6">

									<label class="form-label">Appointment Date</label> <input type="date"
										class="form-control" name="appointmentDate" required>

								</div>

							</div>

							<div class="row g-3 mt-1">

								<div class="col-12 col-md-6">

									<label class="form-label">Email</label> <input type="email" class="form-control"
										name="email" required>

								</div>

								<div class="col-12 col-md-6">

									<label class="form-label">Phone No</label> <input type="text" class="form-control"
										name="phone" required>

								</div>

							</div>

							<div class="row g-3 mt-1">

								<div class="col-12 col-md-6">

									<label class="form-label">Diseases</label> <input type="text" class="form-control"
										name="diseases" required>

								</div>

								<div class="col-12 col-md-6">

									<label class="form-label">Doctor</label> <select class="form-select"
										name="doctorId" required>

										<option value="">--Select Doctor--</option>

										<%
										DoctorDAO dao = new DoctorDAO(DBConnect.getConn());

										List<Doctor> list = dao.getAllDoctors();

										for (Doctor d : list) {
										%>

						<option value="<%=d.getId()%>">
							<%=com.util.HtmlUtil.escape(d.getFullName())%> (<%=com.util.HtmlUtil.escape(d.getSpecializationName())%>)
										</option>

										<%
										}
										%>

									</select>

								</div>

							</div>

							<div class="mt-3">

								<label class="form-label">Full Address</label>

								<textarea rows="4" class="form-control" name="address" required></textarea>

							</div>

							<button type="submit" class="btn btn-success w-100 mt-4">Book
								Appointment</button>

						</form>

					</div>

				</div>

			</div>

		</div>

	</main>

</body>
</html>
