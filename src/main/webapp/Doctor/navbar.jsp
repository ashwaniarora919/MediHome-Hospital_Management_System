<%@page import="com.entity.Doctor"%>
<%
Doctor navbarDoctor = (Doctor) session.getAttribute("docObj");
%>
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
	<div class="container">
		<a class="navbar-brand" href="<%=request.getContextPath()%>/Doctor/index.jsp"><i class="fa-solid fa-house-medical"></i>MediHome <span class="badge rounded-pill text-bg-light ms-2">Doctor</span></a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#doctorNavigation" aria-controls="doctorNavigation" aria-expanded="false" aria-label="Toggle navigation"><span class="navbar-toggler-icon"></span></button>
		<div class="collapse navbar-collapse" id="doctorNavigation">
			<ul class="navbar-nav ms-auto align-items-lg-center gap-lg-1">
				<li class="nav-item"><a class="nav-link" href="<%=request.getContextPath()%>/Doctor/index.jsp">Dashboard</a></li>
				<li class="nav-item ms-lg-2"><button type="button" class="btn btn-outline-light btn-sm theme-toggle" aria-pressed="false" aria-label="Switch to dark mode"><i class="fa-solid fa-moon" aria-hidden="true"></i> <span class="theme-toggle-label">Dark mode</span></button></li>
			</ul>
			<div class="dropdown ms-lg-3">
				<button class="btn btn-light dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false"><%=com.util.HtmlUtil.escape(navbarDoctor.getFullName())%></button>
				<ul class="dropdown-menu dropdown-menu-end"><li><a class="dropdown-item" href="<%=request.getContextPath()%>/doctorLogout">Log out</a></li></ul>
			</div>
		</div>
	</div>
</nav>
