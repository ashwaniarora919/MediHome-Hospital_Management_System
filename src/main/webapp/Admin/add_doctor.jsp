<%
if(session.getAttribute("adminObj")==null){
	response.sendRedirect("../admin_login.jsp");
	return;
}
%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.entity.Specialization"%>
<%@page import="com.dao.SpecializationDAO"%>
<%@page import="com.db.DBConnect"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Add doctor | MediHome</title>

<%@include file="../Component/allcss.jsp"%>

</head>
<body>

	<%@include file="navbar.jsp"%>

	<main class="container auth-shell">
		<div class="card auth-card auth-card--wide">
			<div class="card-body">

				<div class="text-center mb-4">
					<span class="auth-kicker">Administration</span>
					<h1 class="h3 mt-2 mb-0">Add a doctor</h1>
					<p class="text-muted mt-2 mb-0">Create a profile for a new care provider.</p>
				</div>

				<%
				String succMsg = (String) session.getAttribute("succMsg");
				String errorMsg = (String) session.getAttribute("errorMsg");

				if (succMsg != null) {
				%>

				<div class="alert alert-success text-center" role="alert">
					<%=succMsg%>
				</div>

				<%
				session.removeAttribute("succMsg");
				}
				if (errorMsg != null) {
				%>
				<div class="alert alert-danger text-center" role="alert"><%=com.util.HtmlUtil.escape(errorMsg)%></div>
				<%
				session.removeAttribute("errorMsg");
				}
				%>

				<form action="../addDoctor" method="post">

					<div class="mb-3">
						<label class="form-label">Full Name</label> <input type="text" name="fullName"
							required class="form-control">
					</div>

					<div class="mb-3">
						<label class="form-label">Email</label> <input type="email" name="email" required
							class="form-control">
					</div>

					<div class="mb-3">
						<label class="form-label">Password</label> <input type="password" name="password"
							required class="form-control">
					</div>

					<div class="mb-3">
						<label class="form-label" for="specializationId">Specialization</label>
						<select id="specializationId" name="specializationId" required class="form-select">
							<option value="">-- Select specialization --</option>
							<%
							List<Specialization> specializations = new SpecializationDAO(DBConnect.getConn()).getActiveSpecializations();
							for (Specialization specialization : specializations) {
							%>
							<option value="<%=specialization.getId()%>"><%=com.util.HtmlUtil.escape(specialization.getName())%></option>
							<% } %>
						</select>
					</div>

					<button type="submit" class="btn btn-success w-100">Add Doctor</button>

				</form>

			</div>
		</div>
	</main>

</body>
</html>
