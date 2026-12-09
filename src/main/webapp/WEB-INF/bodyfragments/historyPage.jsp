<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<div class="page-head">
	<h1>History and favorites</h1>
	<p>Where you've parked, and the lots you saved from the map.</p>
</div>
<div class="pp-two">
	<div class="pp-card">
		<h2>Parking history</h2>
		<c:choose>
			<c:when test="${empty historyItems}">
				<div class="pp-empty">Nothing yet. <a href="${ctx}/parkinglist">Book your first spot</a>.</div>
			</c:when>
			<c:otherwise>
				<ul class="timeline">
					<c:forEach items="${historyItems}" var="h">
						<li><div class="fw-semibold">${h.area}</div><div class="small pp-muted">${h.date}</div></li>
					</c:forEach>
				</ul>
			</c:otherwise>
		</c:choose>
	</div>
	<div class="pp-card">
		<h2>Favorite lots</h2>
		<c:choose>
			<c:when test="${empty favoriteLots}">
				<div class="pp-empty">Open a lot on the <a href="${ctx}/main">map</a> and save it as a favorite.</div>
			</c:when>
			<c:otherwise>
				<c:forEach items="${favoriteLots}" var="lot">
					<c:set var="lotName" value="${lot.parkingName}" />
					<%@include file="lot-image.jspf" %>
					<a class="fav-lot" href="${ctx}/booking?id=${lot.id}">
						<c:if test="${not empty lotImage}"><img src="${ctx}/resources/image/${lotImage}" alt=""></c:if>
						<div><div class="fw-semibold">${lot.parkingName}</div><div class="small pp-muted">Book a spot <i class="bi bi-arrow-right"></i></div></div>
					</a>
				</c:forEach>
			</c:otherwise>
		</c:choose>
	</div>
</div>
