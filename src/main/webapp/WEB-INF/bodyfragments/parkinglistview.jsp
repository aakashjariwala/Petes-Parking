<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<div class="page-head">
	<h1>Parking lots</h1>
	<p>Every lot on campus. Check which slots are open, then book one.</p>
</div>
<%@include file="businessMessage.jsp" %>
<div class="pp-grid">
	<c:forEach items="${list}" var="li">
		<c:set var="lotName" value="${li.parkingName}" />
		<%@include file="lot-image.jspf" %>
		<div class="pp-card lot-card">
			<c:if test="${not empty lotImage}"><img class="lot-photo" src="${ctx}/resources/image/${lotImage}" alt="Aerial photo of ${li.parkingName}"></c:if>
			<div class="lot-body">
				<h2>${li.parkingName}</h2>
				<p class="pp-muted"><i class="bi bi-geo-alt"></i> ${li.address}</p>
				<p class="pp-muted"><i class="bi bi-p-square"></i> ${li.numberOfSlot} slots</p>
				<div class="d-flex gap-2 mt-3">
					<c:if test="${sessionScope.user.userRole != 'Admin'}"><a class="btn btn-primary flex-fill" href="${ctx}/booking?id=${li.id}">Book a spot</a></c:if>
					<a class="btn btn-secondary flex-fill" href="${ctx}/viewparkingSlot?id=${li.id}">See slots</a>
				</div>
				<c:if test="${sessionScope.user.userRole == 'Admin'}">
					<div class="d-flex gap-3 mt-3 small">
						<a href="${ctx}/parkingEdit?id=${li.id}">Edit</a>
						<a class="text-danger" href="${ctx}/parkingDelete?id=${li.id}">Delete</a>
					</div>
				</c:if>
			</div>
		</div>
	</c:forEach>
</div>
