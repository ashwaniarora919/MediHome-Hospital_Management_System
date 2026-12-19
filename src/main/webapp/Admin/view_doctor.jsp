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
							<th>Specialist</th>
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

							<td><%=d.getFullName()%></td>

							<td><%=d.getEmail()%></td>


							<td><%=d.getSpecialist()%></td>

							<td><a href="edit_doctor.jsp?id=<%=d.getId()%>"
								class="btn btn-sm btn-primary"> Edit </a> <a
								href="../deleteDoctor?id=<%=d.getId()%>"
								class="btn btn-sm btn-danger"
								onclick="return confirm('Delete this doctor?')"> Delete </a></td>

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
