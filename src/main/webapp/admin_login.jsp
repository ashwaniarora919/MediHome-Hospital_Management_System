<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin Login</title>
<%@include file="Component/allcss.jsp"%>
</head>
<body>
	<%@include file="Component/navbar.jsp"%>

	<main class="container auth-shell">
		<div class="card point-card auth-card">
			<div class="card-body">
				<div class="text-center mb-4">
					<span class="auth-kicker">MediHome administration</span>
					<h1 class="h3 mt-2 mb-0">Admin sign in</h1>
					<p class="text-muted mt-2 mb-0">Manage doctors, patients and appointments.</p>
				</div>

				<%
				String successMsg = (String) session.getAttribute("adminSuccMsg");

				if (successMsg != null) {
				%>

				<div class="alert alert-success text-center" role="alert">
					<%=successMsg%>
				</div>

				<%
				session.removeAttribute("adminSuccMsg");
				}
				%>

				<%
				String errorMsg = (String) session.getAttribute("errorMsg");

				if (errorMsg != null) {
				%>

				<div class="alert alert-danger text-center" role="alert">
					<%=errorMsg%>
				</div>

				<%
				session.removeAttribute("errorMsg");
				}
				%>

				<form action="adminLogin" method="post">
					<div class="mb-3">
						<label class="form-label" for="adminEmail">Email Address</label>
						<input required id="adminEmail" name="email" type="email" class="form-control">
					</div>

					<div class="mb-3">
						<label class="form-label" for="adminPassword">Password</label>
						<input required id="adminPassword" name="password" type="password" class="form-control">
					</div>

					<button type="submit" class="btn btn-success w-100">Login</button>
				</form>

			</div>
		</div>
	</main>
</body>
</html>
