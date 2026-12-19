<%
if(session.getAttribute("adminObj")==null){
	response.sendRedirect("../admin_login.jsp");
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
<title>Add doctor | MediHome</title>

<%@include file="../Component/allcss.jsp"%>

</head>
<body>

	<%@include file="navbar.jsp"%>

	<main class="container auth-shell">

		<div class="row">

			<div class="col-md-8 col-lg-6">

				<div class="card">

					<div class="card-body">

						<div class="text-center mb-4"><span class="auth-kicker">Administration</span><h1 class="h3 mt-2 mb-0">Add a doctor</h1><p class="text-muted mt-2 mb-0">Create a profile for a new care provider.</p></div>

						<%
						String succMsg = (String) session.getAttribute("succMsg");

						if (succMsg != null) {
						%>

						<p class="text-center text-success">
							<%=succMsg%>
						</p>

						<%
						session.removeAttribute("succMsg");
						}
						%>

						<form action="../addDoctor" method="post">

							<div class="mb-3">
								<label>Full Name</label> <input type="text" name="fullName"
									required class="form-control">
							</div>

							<div class="mb-3">
								<label>Email</label> <input type="email" name="email" required
									class="form-control">
							</div>

							<div class="mb-3">
								<label>Password</label> <input type="password" name="password"
									required class="form-control">
							</div>

							<div class="mb-3">
								<label>Specialist</label> <input type="text" name="specialist"
									required class="form-control">
							</div>

							<button class="btn btn-success col-md-12">Add Doctor</button>

						</form>

					</div>

				</div>

			</div>

		</div>

	</main>

</body>
</html>
