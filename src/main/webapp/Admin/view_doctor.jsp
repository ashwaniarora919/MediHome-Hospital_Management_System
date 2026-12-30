<%
if(session.getAttribute("adminObj")==null){
	response.sendRedirect("../admin_login.jsp");
	return;
}
%>

<%@page import="java.util.List"%>
<%@page import="com.entity.Doctor"%>
<%@page import="com.dao.DoctorDAO"%>
<%@page import="com.db.DBConnect"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Doctors | MediHome</title>

<%@include file="../Component/allcss.jsp"%>

</head>
<body>

	<%@include file="navbar.jsp"%>

	<main class="container py-4 py-md-5">

		<div class="card">

			<div class="card-body">

				<div class="page-heading"><span class="auth-kicker">Administration</span><h1 class="mt-2 mb-1">Doctors</h1><p class="mb-0">Manage the doctors available in MediHome.</p></div>

				<div class="table-wrap"><table class="table table-striped">

					<thead class="table-success">

						<tr>
							<th>ID</th>
							<th>Full Name</th>
							<th>Email</th>
							<th>Specialization</th>
							<th>Action</th>
						</tr>

					</thead>

					<tbody>

						<%
						DoctorDAO dao = new DoctorDAO(DBConnect.getConn());

						List<Doctor> list = dao.getAllDoctors();

						for (Doctor d : list) {
						%>

						<tr>

							<td><%=d.getId()%></td>

							<td><%=com.util.HtmlUtil.escape(d.getFullName())%></td>

							<td><%=com.util.HtmlUtil.escape(d.getEmail())%></td>

							<td><%=com.util.HtmlUtil.escape(d.getSpecializationName())%></td>

							<td>
								<div class="d-flex flex-wrap gap-2">
									<a href="edit_doctor.jsp?id=<%=d.getId()%>"
										class="btn btn-sm btn-primary">Edit</a>
									<form action="../deleteDoctor" method="post" class="d-inline" onsubmit="return confirm('Delete this doctor?')">
										<input type="hidden" name="id" value="<%=d.getId()%>">
										<button class="btn btn-sm btn-danger" type="submit">Delete</button>
									</form>
								</div>
							</td>

						</tr>

						<%
						}
						%>

					</tbody>

				</table></div>

			</div>

		</div>

	</main>

</body>
</html>
