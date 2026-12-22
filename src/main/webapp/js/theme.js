(function () {
	"use strict";

	var root = document.documentElement;
	var buttons = document.querySelectorAll(".theme-toggle");

	function applyTheme(theme, savePreference) {
		var isDark = theme === "dark";
		root.dataset.theme = isDark ? "dark" : "light";

		buttons.forEach(function (button) {
			button.setAttribute("aria-pressed", String(isDark));
			button.setAttribute("aria-label", isDark ? "Switch to light mode" : "Switch to dark mode");

			var label = button.querySelector(".theme-toggle-label");
			if (label) label.textContent = isDark ? "Light mode" : "Dark mode";

			var icon = button.querySelector("i");
			if (icon) {
				icon.classList.toggle("fa-moon", !isDark);
				icon.classList.toggle("fa-sun", isDark);
			}
		});

		if (savePreference) {
			try {
				localStorage.setItem("medihome-theme", isDark ? "dark" : "light");
			} catch (error) {
				// The current page theme still works if browser storage is unavailable.
			}
		}
	}

	buttons.forEach(function (button) {
		button.addEventListener("click", function () {
			applyTheme(root.dataset.theme === "dark" ? "light" : "dark", true);
		});
	});

	applyTheme(root.dataset.theme === "dark" ? "dark" : "light", false);
})();
