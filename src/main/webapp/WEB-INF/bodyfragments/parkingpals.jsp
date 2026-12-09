<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<div class="page-head">
	<h1>Parking Pals</h1>
	<p>Add friends to see their profiles and start carpools together.</p>
</div>
<div class="pp-two">
	<div>
		<div class="pp-card">
			<h2>My Parking Pals</h2>
			<c:if test="${empty friends}"><div class="pp-empty">No pals yet. Find someone below and send a request.</div></c:if>
			<c:forEach items="${friends}" var="f">
				<c:set var="mine" value="${f.senderEmail == user.email}" />
				<c:set var="fFirst" value="${mine ? f.recipientFirstName : f.senderFirstName}" />
				<c:set var="fLast" value="${mine ? f.recipientLastName : f.senderLastName}" />
				<c:set var="fEmail" value="${mine ? f.recipientEmail : f.senderEmail}" />
				<div class="person-row">
					<span class="app-avatar">${fn:substring(fFirst, 0, 1)}${fn:substring(fLast, 0, 1)}</span>
					<div class="flex-fill"><div class="fw-semibold">${fFirst} ${fLast}</div><div class="small pp-muted">${fEmail}</div></div>
					<form method="post" action="${ctx}/friendpage"><button class="btn btn-sm btn-secondary" type="submit" name="email" value="${fEmail}">View</button></form>
					<form method="post" action="${ctx}/removeFriend">
						<input type="hidden" name="requestSentBy" value="${mine ? 'user' : 'friend'}">
						<button class="btn btn-sm btn-secondary" type="submit" name="email" value="${fEmail}" aria-label="Remove ${fFirst}"><i class="bi bi-x-lg"></i></button>
					</form>
				</div>
			</c:forEach>
		</div>
		<div class="pp-card">
			<h2>Find people</h2>
			<input class="form-control mb-2" type="search" id="search" placeholder="Search by name or email" autocomplete="off">
			<div id="people">
			<c:forEach items="${users}" var="li">
				<c:if test="${li.email != user.email && li.userRole != 'Admin'}">
					<c:set var="isFriend" value="false" />
					<c:forEach items="${friends}" var="friend">
						<c:if test="${li.email == friend.senderEmail || li.email == friend.recipientEmail}"><c:set var="isFriend" value="true" /></c:if>
					</c:forEach>
					<c:if test="${not isFriend}">
						<c:set var="isPending" value="false" />
						<c:forEach items="${outgoingRequests}" var="out">
							<c:if test="${li.email == out.recipientEmail}"><c:set var="isPending" value="true" /></c:if>
						</c:forEach>
						<div class="person-row" data-search="${fn:toLowerCase(li.firstName)} ${fn:toLowerCase(li.lastName)} ${fn:toLowerCase(li.email)}">
							<span class="app-avatar">${fn:substring(li.firstName, 0, 1)}${fn:substring(li.lastName, 0, 1)}</span>
							<div class="flex-fill"><div class="fw-semibold">${li.firstName} ${li.lastName}</div><div class="small pp-muted">${li.email}</div></div>
							<form method="post" action="${ctx}/friendInvite">
								<input type="hidden" name="email" value="${li.email}">
								<c:choose>
									<c:when test="${isPending}"><button class="btn btn-sm btn-secondary" type="button" disabled>Request sent</button></c:when>
									<c:otherwise><button class="btn btn-sm btn-primary" type="submit" name="submit"><i class="bi bi-person-plus"></i> Add</button></c:otherwise>
								</c:choose>
							</form>
						</div>
					</c:if>
				</c:if>
			</c:forEach>
			</div>
		</div>
	</div>
	<div class="pp-card">
		<h2>Requests</h2>
		<c:choose>
			<c:when test="${empty requests}"><div class="pp-empty">No requests right now.</div></c:when>
			<c:otherwise>
				<c:forEach items="${requests}" var="r">
					<form class="person-row" method="post" action="${ctx}/friendInviteResponse">
						<input type="hidden" name="email" value="${r.senderEmail}">
						<span class="app-avatar">${fn:substring(r.senderFirstName, 0, 1)}${fn:substring(r.senderLastName, 0, 1)}</span>
						<div class="flex-fill fw-semibold">${r.senderFirstName} ${r.senderLastName}</div>
						<button class="btn btn-sm btn-primary" type="submit" name="action" value="accept">Accept</button>
						<button class="btn btn-sm btn-secondary" type="submit" name="action" value="reject">Decline</button>
					</form>
				</c:forEach>
			</c:otherwise>
		</c:choose>
	</div>
</div>
<script>
	// The search box never filtered anything before.
	document.getElementById('search').addEventListener('input', function () {
		var q = this.value.trim().toLowerCase();
		document.querySelectorAll('#people .person-row').forEach(function (row) {
			row.style.display = row.dataset.search.indexOf(q) === -1 ? 'none' : '';
		});
	});
</script>
