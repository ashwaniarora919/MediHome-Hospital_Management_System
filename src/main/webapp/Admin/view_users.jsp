<%@page import="java.util.List"%>
<%@page import="com.dao.UserDAO"%>
<%@page import="com.entity.User"%>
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
<title>Patients | MediHome</title>
<%@include file="../Component/allcss.jsp"%>
</head>
<body>

<%@include file="navbar.jsp"%>

<main class="container py-4 py-md-5">

	<div class="page-heading"><span class="auth-kicker">Administration</span><h1 class="mt-2 mb-1">Patients</h1><p class="mb-0">Registered MediHome patient accounts.</p></div>

	<div class="table-wrap"><table class="table table-striped">

		<thead class="table-success">

			<tr>
				<th>ID</th>
				<th>Full Name</th>
				<th>Email</th>
			</tr>

		</thead>

		<tbody>

			<%
			UserDAO dao = new UserDAO(DBConnect.getConn());

			List<User> list = dao.getAllUsers();

			for(User u:list){
			%>

			<tr>
				<td><%=u.getId()%></td>
				<td><%=com.util.HtmlUtil.escape(u.getFullName())%></td>
				<td><%=com.util.HtmlUtil.escape(u.getEmail())%></td>
			</tr>

			<%
			}
			%>

		</tbody>

	</table></div>

</main>

</body>
</html>
