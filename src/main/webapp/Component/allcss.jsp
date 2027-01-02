<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css"
	integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw=="
	crossorigin="anonymous" referrerpolicy="no-referrer" />

<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
	crossorigin="anonymous">
	
</script>
<script>
	(function () {
		try {
			var savedTheme = localStorage.getItem("medihome-theme");
			var systemPrefersDark = window.matchMedia("(prefers-color-scheme: dark)").matches;
			document.documentElement.dataset.theme = savedTheme || (systemPrefersDark ? "dark" : "light");
		} catch (error) {
			document.documentElement.dataset.theme = "light";
		}
	})();
</script>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/app.css?v=6">
<script src="<%=request.getContextPath()%>/js/theme.js" defer></script>
<%
	StringBuilder mhToastsJson = new StringBuilder("[");
	boolean mhHasToast = false;
	if (session != null) {
		String[][] mhToastKeys = {
			{ "adminSuccMsg", "success" },
			{ "succMsg", "success" },
			{ "errorMsg", "danger" }
		};
		for (String[] mhEntry : mhToastKeys) {
			Object mhRaw = session.getAttribute(mhEntry[0]);
			if (mhRaw != null) {
				String mhMsg = mhRaw.toString()
					.replace("\\", "\\\\")
					.replace("\"", "\\\"")
					.replace("\r", "")
					.replace("\n", " ")
					.replace("<", "\\u003c")
					.replace(">", "\\u003e");
				if (mhHasToast) mhToastsJson.append(",");
				mhToastsJson.append("{\"type\":\"").append(mhEntry[1]).append("\",\"message\":\"").append(mhMsg).append("\"}");
				mhHasToast = true;
				session.removeAttribute(mhEntry[0]);
			}
		}
	}
	mhToastsJson.append("]");
%>
<script>
	window.__mediHomeToasts = <%=mhToastsJson.toString()%>;
</script>
<script src="<%=request.getContextPath()%>/js/toast.js" defer></script>
