<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="open" value="0" />
<c:forEach items="${list}" var="li"><c:if test="${li.status}"><c:set var="open" value="${open + 1}" /></c:if></c:forEach>
<div class="page-head d-flex flex-wrap justify-content-between align-items-end gap-3">
	<div>
		<a class="small" href="${ctx}/parkinglist"><i class="bi bi-arrow-left"></i> All lots</a>
		<h1 class="mt-2">${empty parking ? 'Slots' : parking.parkingName}</h1>
		<p>${open} of ${list.size()} slots open right now.</p>
	</div>
	<c:if test="${sessionScope.user.userRole != 'Admin' && parking != null}"><a class="btn btn-primary" href="${ctx}/booking?id=${parking.id}">Book a spot</a></c:if>
</div>
<%@include file="businessMessage.jsp" %>
<div class="slot-grid">
	<c:forEach items="${list}" var="li">
		<div class="slot ${li.status ? 'free' : 'taken'}">
			<div class="slot-num">${li.slot}</div>
			<div class="slot-state">${li.status ? 'Open' : 'Booked'}</div>
			<c:if test="${!li.status && sessionScope.user.userRole == 'Admin'}">
				<a class="small" href="${ctx}/updateslot?id=${li.id}">Mark open</a>
			</c:if>
		</div>
	</c:forEach>
</div>
