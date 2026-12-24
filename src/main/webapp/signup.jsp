<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>User Registration</title>
<%@include file="Component/allcss.jsp"%>
</head>
<body>

	<%@include file="Component/navbar.jsp"%>

	<main class="container auth-shell">
		<div class="card auth-card">
			<div class="card-body">

				<div class="text-center mb-4">
					<span class="auth-kicker">Patient portal</span>
					<h1 class="h3 mt-2 mb-0">Create your account</h1>
					<p class="text-muted mt-2 mb-0">Register to book and manage appointments.</p>
				</div>

				<%
				String succMsg = (String) session.getAttribute("succMsg");
				if (succMsg != null) {
				%>
				<div class="alert alert-success text-center" role="alert">
					<%=succMsg%>
				</div>
				<%
				session.removeAttribute("succMsg");
				}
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

				<form action="userRegister" method="post">

					<div class="mb-3">
						<label class="form-label" for="registerFullName">Full Name</label>
						<input id="registerFullName" type="text" name="fullName" class="form-control" required>
					</div>

					<div class="mb-3">
						<label class="form-label" for="registerEmail">Email</label>
						<input id="registerEmail" type="email" name="email" class="form-control" required>
					</div>

					<div class="mb-3">
						<label class="form-label" for="registerPassword">Password</label>
						<input id="registerPassword" type="password" name="password" class="form-control" required>
					</div>

					<button type="submit" class="btn btn-success w-100">Register</button>

				</form>

				<p class="text-center mt-3 mb-0">
					Already have an account? <a href="user_login.jsp" class="text-decoration-underline">Login Here</a>
				</p>

			</div>
		</div>
	</main>

</body>
</html>
