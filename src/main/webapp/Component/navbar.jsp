<nav class="navbar navbar-expand-lg navbar-dark bg-success">
	<div class="container">
		<a class="navbar-brand" href="<%=request.getContextPath()%>/index.jsp"><i class="fa-solid fa-house-medical"></i>MediHome</a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#publicNavigation" aria-controls="publicNavigation" aria-expanded="false" aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="publicNavigation">
			<ul class="navbar-nav ms-auto align-items-lg-center gap-lg-1">
				<li class="nav-item"><a class="nav-link" href="<%=request.getContextPath()%>/index.jsp">Home</a></li>
				<li class="nav-item"><a class="nav-link" href="<%=request.getContextPath()%>/user_login.jsp">Patients</a></li>
				<li class="nav-item"><a class="nav-link" href="<%=request.getContextPath()%>/doctor_login.jsp">Doctors</a></li>
				<li class="nav-item ms-lg-2"><button type="button" class="btn btn-outline-light btn-sm theme-toggle" aria-pressed="false" aria-label="Switch to dark mode"><i class="fa-solid fa-moon" aria-hidden="true"></i> <span class="theme-toggle-label">Dark mode</span></button></li>
				<li class="nav-item ms-lg-2"><a class="btn btn-light btn-sm px-3" href="<%=request.getContextPath()%>/admin_login.jsp">Admin login</a></li>
			</ul>
		</div>
	</div>
</nav>
