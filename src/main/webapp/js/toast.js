(function () {
	"use strict";

	function showToast(container, item) {
		var isError = item.type === "danger";
		var toast = document.createElement("div");
		toast.className = "toast mh-toast " + (isError ? "mh-toast--danger" : "mh-toast--success");
		toast.setAttribute("role", isError ? "alert" : "status");
		toast.setAttribute("aria-live", isError ? "assertive" : "polite");
		toast.setAttribute("aria-atomic", "true");

		var body = document.createElement("div");
		body.className = "d-flex align-items-center gap-2 p-3";

		var icon = document.createElement("i");
		icon.className = "fa-solid " + (isError ? "fa-circle-exclamation" : "fa-circle-check") + " mh-toast-icon";
		icon.setAttribute("aria-hidden", "true");

		var text = document.createElement("div");
		text.className = "toast-body p-0 flex-grow-1 fw-medium";
		text.textContent = item.message;

		var closeBtn = document.createElement("button");
		closeBtn.type = "button";
		closeBtn.className = "btn-close ms-2";
		closeBtn.setAttribute("data-bs-dismiss", "toast");
		closeBtn.setAttribute("aria-label", "Close");

		body.appendChild(icon);
		body.appendChild(text);
		body.appendChild(closeBtn);
		toast.appendChild(body);
		container.appendChild(toast);

		toast.addEventListener("hidden.bs.toast", function () {
			toast.remove();
			if (!container.hasChildNodes()) {
				container.remove();
			}
		});

		if (window.bootstrap && window.bootstrap.Toast) {
			window.bootstrap.Toast.getOrCreateInstance(toast, {
				autohide: true,
				delay: 4000
			}).show();
		} else {
			toast.classList.add("show");
		}
	}

	function initToasts() {
		var items = window.__mediHomeToasts;
		if (!Array.isArray(items) || items.length === 0) return;

		var container = document.createElement("div");
		container.className = "toast-container position-fixed top-0 end-0 p-3 mh-toast-container";
		document.body.appendChild(container);

		items.forEach(function (item) {
			if (item && item.message) {
				showToast(container, item);
			}
		});
	}

	if (document.readyState === "loading") {
		document.addEventListener("DOMContentLoaded", initToasts);
	} else {
		initToasts();
	}
})();
