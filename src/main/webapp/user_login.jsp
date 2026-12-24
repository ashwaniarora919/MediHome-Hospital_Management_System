<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>User Login</title>
<%@include file="Component/allcss.jsp"%>
</head>
<body>
	<%@include file="Component/navbar.jsp"%>

	<main class="container auth-shell">
		<div class="card point-card auth-card">
			<div class="card-body">
				<div class="text-center mb-4">
					<span class="auth-kicker">Patient portal</span>
					<h1 class="h3 mt-2 mb-0">Welcome back</h1>
					<p class="text-muted mt-2 mb-0">Sign in to manage your appointments.</p>
				</div>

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

				<form action="userLogin" method="post">
					<div class="mb-3">
						<label class="form-label" for="userEmail">Email Address</label>
						<input required id="userEmail" name="email" type="email" class="form-control">
					</div>

					<div class="mb-3">
						<label class="form-label" for="userPassword">Password</label>
						<input required id="userPassword" name="password" type="password" class="form-control">
					</div>

					<button type="submit" class="btn btn-success w-100">Login</button>
				</form>

				<p class="text-center mt-3 mb-0">
					Don't have an account? <a href="signup.jsp" class="text-decoration-underline">Create one</a>
				</p>

			</div>
		</div>
	</main>
</body>
</html>
