<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<div class="page-head">
	<h1>Carpools</h1>
	<p>Share a spot with your Parking Pals. The leader books for the whole carpool.</p>
</div>
<c:forEach items="${messages}" var="m"><div class="alert alert-success py-2">${m}</div></c:forEach>
<c:forEach items="${errors}" var="e"><div class="alert alert-danger py-2">${e}</div></c:forEach>
<div class="pp-two">
	<div>
		<c:choose>
			<c:when test="${hasCarpool}">
				<div class="pp-card">
					<div class="d-flex justify-content-between align-items-start gap-3">
						<div><div class="pp-section-title mb-1">Your carpool</div><h2 class="mb-0" style="font-size: 24px">${carPoolName}</h2></div>
						<a class="btn btn-sm btn-secondary" href="${ctx}/leaveCarpool">Leave</a>
					</div>
					<div class="pp-section-title mt-4">Members</div>
					<c:forEach items="${members}" var="member">
						<c:set var="isLead" value="${fn:startsWith(member, '(leader) ')}" />
						<c:set var="name" value="${isLead ? fn:substringAfter(member, '(leader) ') : member}" />
						<div class="person-row">
							<span class="app-avatar">${fn:substring(name, 0, 1)}${fn:substring(fn:substringAfter(name, ' '), 0, 1)}</span>
							<div class="flex-fill fw-semibold">${name}</div>
							<c:if test="${isLead}"><span class="pp-badge gold">Leader</span></c:if>
						</div>
					</c:forEach>
				</div>
				<div class="pp-card">
					<h2>Reservation</h2>
					<c:choose>
						<c:when test="${hasReservation}">
							<div class="fw-semibold">${reservation.parkingName}</div>
							<div class="pp-muted"><fmt:formatDate value="${reservation.fromBookingDate}" pattern="EEE, MMM d" />, ${reservation.fromTime} to ${reservation.toTime}</div>
						</c:when>
						<c:otherwise><div class="pp-empty">No reservation yet. <c:if test="${isLeader}"><a href="${ctx}/parkinglist">Book a spot</a> for the carpool.</c:if></div></c:otherwise>
					</c:choose>
				</div>
			</c:when>
			<c:otherwise>
				<form class="pp-card" method="post" action="${ctx}/createCarpool">
					<h2>Start a carpool</h2>
					<label class="form-label" for="carPoolName">Name</label>
					<input class="form-control mb-3" type="text" id="carPoolName" name="carPoolName" placeholder="Morning commute" required>
					<button class="btn btn-primary" type="submit">Create carpool</button>
				</form>
			</c:otherwise>
		</c:choose>
	</div>
	<div>
		<c:if test="${hasCarpool && isLeader}">
			<form class="pp-card" method="post" action="${ctx}/carpoolInvite">
				<h2>Invite a pal</h2>
				<label class="form-label" for="friend-email">Their email</label>
				<input class="form-control mb-3" type="email" id="friend-email" name="email" required>
				<button class="btn btn-primary" type="submit">Send invite</button>
			</form>
		</c:if>
		<div class="pp-card">
			<h2>Invitations</h2>
			<c:choose>
				<c:when test="${empty invitations}"><div class="pp-empty">No invitations right now.</div></c:when>
				<c:otherwise>
					<c:forEach items="${invitations}" var="invite">
						<form class="person-row" action="${ctx}/inviteResponse" method="post">
							<input type="hidden" name="carPoolName" value="${invite}">
							<div class="flex-fill fw-semibold">${invite}</div>
							<button class="btn btn-sm btn-primary" type="submit" name="action" value="accept">Join</button>
							<button class="btn btn-sm btn-secondary" type="submit" name="action" value="reject">Decline</button>
						</form>
					</c:forEach>
				</c:otherwise>
			</c:choose>
		</div>
	</div>
</div>
