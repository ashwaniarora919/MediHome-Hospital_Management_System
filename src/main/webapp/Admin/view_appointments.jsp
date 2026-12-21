<%@page import="java.util.List"%>
<%@page import="com.entity.Appointment"%>
<%@page import="com.dao.AppointmentDAO"%>
<%@page import="com.db.DBConnect"%>

<%
if(session.getAttribute("adminObj")==null){
	response.sendRedirect("../admin_login.jsp");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>All Appointments</title>
<%@include file="../Component/allcss.jsp"%>
</head>
<body>

<%@include file="navbar.jsp"%>

<main class="container py-4 py-md-5">

	<div class="page-heading"><span class="auth-kicker">Administration</span><h1 class="mt-2 mb-1">Appointments</h1><p class="mb-0">Review patient appointment requests.</p></div>

	<div class="table-wrap"><table class="table table-striped">

		<thead class="table-success">

			<tr>
				<th>ID</th>
				<th>Patient</th>
				<th>Gender</th>
				<th>Age</th>
				<th>Date</th>
				<th>Disease</th>
				<th>Status</th>
			</tr>

		</thead>

		<tbody>

			<%
			AppointmentDAO dao =
			new AppointmentDAO(DBConnect.getConn());

			List<Appointment> list =
			dao.getAllAppointments();

			for(Appointment ap:list){
			%>

			<tr>
				<td><%=ap.getId()%></td>
				<td><%=com.util.HtmlUtil.escape(ap.getFullName())%></td>
				<td><%=com.util.HtmlUtil.escape(ap.getGender())%></td>
				<td><%=com.util.HtmlUtil.escape(ap.getAge())%></td>
				<td><%=com.util.HtmlUtil.escape(ap.getAppointmentDate())%></td>
				<td><%=com.util.HtmlUtil.escape(ap.getDiseases())%></td>
				<td><%=com.util.HtmlUtil.escape(ap.getStatus())%></td>
			</tr>

			<%
			}
			%>

		</tbody>

	</table></div>

</main>

</body>
</html>
