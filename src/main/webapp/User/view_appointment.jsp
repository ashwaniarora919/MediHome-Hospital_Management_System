<%
if(session.getAttribute("userObj")==null){
	response.sendRedirect("../user_login.jsp");
	return;
}
%>

<%@page import="java.util.List"%>
<%@page import="com.entity.User"%>
<%@page import="com.entity.Doctor"%>
<%@page import="com.entity.Appointment"%>
<%@page import="com.dao.DoctorDAO"%>
<%@page import="com.dao.AppointmentDAO"%>
<%@page import="com.db.DBConnect"%>

<%
User user=(User)session.getAttribute("userObj");

if(user==null){
	response.sendRedirect("../user_login.jsp");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>My Appointments</title>

<%@include file="../Component/allcss.jsp"%>

</head>
<body>

<%@include file="navbar.jsp"%>

<main class="container py-4 py-md-5">

	<div class="page-heading"><span class="auth-kicker">Patient portal</span><h1 class="mt-2 mb-1">My appointments</h1><p class="mb-0">See the details and current status of your requests.</p></div>

<div class="table-wrap"><table class="table">

<thead>

<tr>

<th>Doctor Name</th>
<th>Specialization</th>
<th>Date</th>
<th>Disease</th>
<th>Status</th>

</tr>

</thead>

<tbody>

<%

AppointmentDAO dao =
new AppointmentDAO(DBConnect.getConn());

DoctorDAO ddao =
new DoctorDAO(DBConnect.getConn());

List<Appointment> list =
dao.getAllAppointmentByLoginUser(user.getId());

for(Appointment ap:list){

Doctor d =
ddao.getDoctorById(ap.getDoctorId());

%>

<tr>

<td><%=d == null ? "Doctor unavailable" : com.util.HtmlUtil.escape(d.getFullName())%></td>

<td><%=d == null ? "" : com.util.HtmlUtil.escape(d.getSpecializationName())%></td>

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
