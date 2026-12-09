<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="path" value="${requestScope['javax.servlet.forward.servlet_path']}" />
<nav class="app-nav navbar navbar-expand-lg" data-bs-theme="dark">
	<div class="container-xl">
		<a class="navbar-brand app-brand" href="${ctx}/${sessionScope.user.userRole == 'Admin' ? 'adminview' : 'main'}">
			<img src="${ctx}/resources/image/pp-mark.svg" alt="" width="28" height="28"> Pete's Parking
		</a>
		<c:if test="${sessionScope.user != null}">
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#appNav" aria-controls="appNav" aria-expanded="false" aria-label="Menu">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="appNav">
			<ul class="navbar-nav me-auto">
				<c:if test="${sessionScope.user.userRole == 'Student'}">
					<li class="nav-item"><a class="nav-link ${path == '/main' ? 'active' : ''}" href="${ctx}/main">Map</a></li>
					<li class="nav-item"><a class="nav-link ${path == '/parkinglist' ? 'active' : ''}" href="${ctx}/parkinglist">Lots</a></li>
					<li class="nav-item"><a class="nav-link ${path == '/bookinglist' ? 'active' : ''}" href="${ctx}/bookinglist">My bookings</a></li>
					<li class="nav-item"><a class="nav-link ${path == '/parkingpals' ? 'active' : ''}" href="${ctx}/parkingpals">Parking Pals</a></li>
					<li class="nav-item"><a class="nav-link ${path == '/carpool' ? 'active' : ''}" href="${ctx}/carpool">Carpools</a></li>
					<li class="nav-item"><a class="nav-link ${path == '/leaderboard' ? 'active' : ''}" href="${ctx}/leaderboard">Leaderboard</a></li>
				</c:if>
				<c:if test="${sessionScope.user.userRole == 'Admin'}">
					<li class="nav-item"><a class="nav-link ${path == '/adminview' ? 'active' : ''}" href="${ctx}/adminview">Lots</a></li>
					<li class="nav-item"><a class="nav-link ${path == '/userList' ? 'active' : ''}" href="${ctx}/userList">Users</a></li>
					<li class="nav-item"><a class="nav-link ${path == '/admin/managepoints' ? 'active' : ''}" href="${ctx}/admin/managepoints">Points</a></li>
					<li class="nav-item"><a class="nav-link ${path == '/admin/review-exp' ? 'active' : ''}" href="${ctx}/admin/review-exp">Expired permits</a></li>
					<li class="nav-item"><a class="nav-link ${path == '/admin/review-poorpark' ? 'active' : ''}" href="${ctx}/admin/review-poorpark">Poor parking</a></li>
				</c:if>
			</ul>
			<ul class="navbar-nav align-items-lg-center gap-lg-1">
				<c:if test="${sessionScope.user.userRole == 'Student'}">
				<li class="nav-item dropdown">
					<a class="nav-link app-bell" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false" aria-label="Notifications">
						<i class="bi bi-bell"></i>
						<c:if test="${not empty notifications}"><span class="app-bell-dot"></span></c:if>
					</a>
					<div class="dropdown-menu dropdown-menu-end app-notifications">
						<h6 class="dropdown-header">Notifications</h6>
						<c:if test="${empty notifications}"><p class="px-3 py-2 mb-0 text-body-secondary small">You're all caught up.</p></c:if>
						<c:forEach items="${notifications}" var="notif" varStatus="status">
							<a class="dropdown-item" href="${ctx}/${notificationUrls[status.index]}">
								<div>${notif.message}</div>
								<div class="small text-body-secondary">${notif.timeStamp}</div>
							</a>
						</c:forEach>
					</div>
				</li>
				</c:if>
				<li class="nav-item dropdown">
					<a class="nav-link dropdown-toggle app-account" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
						<span class="app-avatar">${fn:substring(sessionScope.user.firstName, 0, 1)}${fn:substring(sessionScope.user.lastName, 0, 1)}</span>
						${sessionScope.user.firstName}
					</a>
					<ul class="dropdown-menu dropdown-menu-end">
						<c:if test="${sessionScope.user.userRole == 'Student'}">
						<li><a class="dropdown-item" href="${ctx}/profile"><i class="bi bi-person"></i> Profile and car</a></li>
						<li><a class="dropdown-item" href="${ctx}/history"><i class="bi bi-clock-history"></i> Parking history</a></li>
						<li><a class="dropdown-item" href="${ctx}/paymentlist"><i class="bi bi-credit-card"></i> Payments</a></li>
						<li><a class="dropdown-item" href="${ctx}/referrals"><i class="bi bi-gift"></i> Referrals</a></li>
						<li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item" href="${ctx}/exp-report"><i class="bi bi-flag"></i> Report an expired meter</a></li>
						<li><a class="dropdown-item" href="${ctx}/poorpark-report"><i class="bi bi-cone-striped"></i> Report poor parking</a></li>
						<li><hr class="dropdown-divider"></li>
						</c:if>
						<li><a class="dropdown-item" href="${ctx}/settings"><i class="bi bi-gear"></i> Settings</a></li>
						<li><a class="dropdown-item" href="${ctx}/help"><i class="bi bi-question-circle"></i> Help</a></li>
						<li><hr class="dropdown-divider"></li>
						<li><a class="dropdown-item" href="${ctx}/logout"><i class="bi bi-box-arrow-right"></i> Log out</a></li>
					</ul>
				</li>
			</ul>
		</div>
		</c:if>
	</div>
</nav>
