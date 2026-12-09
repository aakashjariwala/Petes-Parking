<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="page-head"><h1>Settings</h1><p>How the app looks on this device, and which emails you get.</p></div>
<div class="pp-two">
	<form class="pp-card" method="post" action="${pageContext.request.contextPath}/settingsSaveEmail">
		<h2>Email notifications</h2>
		<div class="form-check form-switch setting">
			<input class="form-check-input" type="checkbox" role="switch" id="palPref" name="palPref" value="true" ${parkingPalPref ? 'checked' : ''}>
			<label class="form-check-label" for="palPref"><strong>Parking Pals</strong><span>When someone sends you a request, and when yours is accepted or declined.</span></label>
		</div>
		<div class="form-check form-switch setting">
			<input class="form-check-input" type="checkbox" role="switch" id="repPref" name="repPref" value="true" ${reportPref ? 'checked' : ''}>
			<label class="form-check-label" for="repPref"><strong>Reports</strong><span>When someone reports a parking problem with your car.</span></label>
		</div>
		<div class="form-check form-switch setting">
			<input class="form-check-input" type="checkbox" role="switch" id="expPref" name="expPref" value="true" ${expirationPref ? 'checked' : ''}>
			<label class="form-check-label" for="expPref"><strong>Expiring timer</strong><span>Before your booked time runs out.</span></label>
		</div>
		<div class="d-flex align-items-center gap-2 ms-5 mb-4">
			<input class="form-control" style="max-width: 90px" type="number" id="timerInput" name="timerInput" min="1" value="${theTimer}" ${expirationPref ? '' : 'disabled'}>
			<label class="pp-muted" for="timerInput">minutes before it ends</label>
		</div>
		<button class="btn btn-primary" type="submit">Save</button>
	</form>
	<div class="pp-card">
		<h2>Appearance</h2>
		<p class="pp-muted small">Saved in this browser.</p>
		<div class="theme-pick">
			<input class="btn-check" type="radio" name="theme" id="theme-light" value="light">
			<label class="btn btn-secondary" for="theme-light"><i class="bi bi-sun"></i> Light</label>
			<input class="btn-check" type="radio" name="theme" id="theme-dark" value="dark">
			<label class="btn btn-secondary" for="theme-dark"><i class="bi bi-moon-stars"></i> Dark</label>
		</div>
	</div>
</div>
<script>
	// The theme now applies the moment you pick it, on every page (the layout reads it). It used to need a
	// separate Save button and a page-by-page script that only recolored some elements.
	(function () {
		var current = localStorage.getItem('themePreference') === 'dark' ? 'dark' : 'light';
		document.getElementById('theme-' + current).checked = true;
		document.querySelectorAll('input[name=theme]').forEach(function (r) {
			r.addEventListener('change', function () {
				localStorage.setItem('themePreference', r.value);
				document.documentElement.setAttribute('data-bs-theme', r.value);
			});
		});
		var exp = document.getElementById('expPref'), timer = document.getElementById('timerInput');
		exp.addEventListener('change', function () { timer.disabled = !exp.checked; });
	})();
</script>
