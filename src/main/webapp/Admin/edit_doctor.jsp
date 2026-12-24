<%
if(session.getAttribute("adminObj")==null){
	response.sendRedirect("../admin_login.jsp");
	return;
}
%>

<%@page import="com.entity.Doctor"%>
<%@page import="com.dao.DoctorDAO"%>
<%@page import="com.db.DBConnect"%>

<%
int id = Integer.parseInt(request.getParameter("id"));

DoctorDAO dao = new DoctorDAO(DBConnect.getConn());

Doctor d = dao.getDoctorById(id);
if (d == null) { response.sendError(404); return; }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Edit doctor | MediHome</title>

<%@include file="../Component/allcss.jsp"%>

</head>
<body>

	<%@include file="navbar.jsp"%>

	<main class="container py-4 py-md-5">

		<div class="row justify-content-center">

			<div class="col-12 col-sm-10 col-md-8 col-lg-6">

				<div class="card">

					<div class="card-body">

						<div class="text-center mb-4"><span class="auth-kicker">Administration</span><h1 class="h3 mt-2 mb-0">Edit doctor profile</h1><p class="text-muted mt-2 mb-0">Update the provider’s account details.</p></div>

						<form action="../updateDoctor" method="post">

							<input type="hidden" name="id" value="<%=d.getId()%>">

							<div class="mb-3">

								<label>Full Name</label> <input type="text" name="fullname"
								value="<%=com.util.HtmlUtil.escape(d.getFullName())%>" class="form-control" required>

							</div>

							<div class="mb-3">

								<label>Email</label> <input type="email" name="email"
								value="<%=com.util.HtmlUtil.escape(d.getEmail())%>" class="form-control" required>

							</div>

							<div class="mb-3">

							<label>New Password (leave blank to keep current password)</label> <input type="password" name="password"
									class="form-control">

							</div>

							<div class="mb-3">

								<label>Specialist</label> <input type="text" name="specialist"
								value="<%=com.util.HtmlUtil.escape(d.getSpecialist())%>" class="form-control" required>

							</div>

							<button type="submit" class="btn btn-success w-100">Update Doctor</button>

						</form>

					</div>

				</div>

			</div>

		</div>

	</main>

</body>
</html>
