<%-- Log in. The background is the app's own campus map, dimmed; it used to hotlink a photo from another site. --%>
<div class="auth-page">
	<div class="auth-card pp-card">
		<div class="auth-brand">
			<img src="${pageContext.request.contextPath}/resources/image/pp-mark.svg" alt="" width="44" height="44">
			<div>
				<h1>Pete's Parking</h1>
				<p>Find and book a spot on campus.</p>
			</div>
		</div>
		<%@include file="businessMessage.jsp" %>
		<form method="post" action="${pageContext.request.contextPath}/auth">
			<label class="form-label" for="email">Email</label>
			<input class="form-control mb-3" type="email" id="email" name="email" autocomplete="email" required>
			<div class="d-flex justify-content-between">
				<label class="form-label" for="password">Password</label>
				<a class="small" href="${pageContext.request.contextPath}/forgotpassword">Forgot it?</a>
			</div>
			<input class="form-control mb-4" type="password" id="password" name="password" autocomplete="current-password" required>
			<input class="btn btn-primary w-100 py-2" type="submit" value="Log in">
		</form>
		<p class="text-center mt-4 mb-0 pp-muted">New here? <a href="${pageContext.request.contextPath}/signup">Create an account</a> &middot; <a href="${pageContext.request.contextPath}/help">Help</a></p>
	</div>
</div>
