<nav class="navbar navbar-expand-lg navbar-dark bg-success">
	<div class="container-fluid">
		<a class="navbar-brand" href="index.jsp"><i class="fa-solid fa-house-medical"></i>MediHome <span class="badge rounded-pill text-bg-light ms-2">Admin</span></a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#adminNavigation"
			aria-controls="adminNavigation" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="adminNavigation">
			<ul class="navbar-nav ms-auto mb-2 mb-lg-0 align-items-lg-center">

				<li class="nav-item"><a class="nav-link active"
					href="index.jsp"> Dashboard </a></li>

				<li class="nav-item"><a class="nav-link active"
					href="add_doctor.jsp"> Add Doctor </a></li>

				<li class="nav-item"><a class="nav-link active"
					href="view_doctor.jsp"> View Doctors </a></li>
				<li class="nav-item"><a class="nav-link" href="view_users.jsp">Users</a></li>
				<li class="nav-item"><a class="nav-link" href="view_appointments.jsp">Appointments</a></li>
				<li class="nav-item ms-lg-2"><button type="button" class="btn btn-outline-light btn-sm theme-toggle" aria-pressed="false" aria-label="Switch to dark mode"><i class="fa-solid fa-moon" aria-hidden="true"></i> <span class="theme-toggle-label">Dark mode</span></button></li>

			</ul>

			<div class="dropdown ms-lg-3">
				<button class="btn btn-light dropdown-toggle" type="button"
					data-bs-toggle="dropdown" aria-expanded="false">Admin</button>
				<ul class="dropdown-menu dropdown-menu-end">
					<li><a class="dropdown-item" href="../adminLogout">Logout</a></li>
				</ul>
			</div>

		</div>
	</div>
</nav>
