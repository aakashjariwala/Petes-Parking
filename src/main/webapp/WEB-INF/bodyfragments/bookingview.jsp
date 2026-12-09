<%@taglib uri="http://www.springframework.org/tags/form" prefix="sf"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@taglib uri="http://www.springframework.org/tags" prefix="s"%>
<%@page import="java.text.SimpleDateFormat"%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="today" value="<%= new SimpleDateFormat(\"yyyy-MM-dd\").format(new java.util.Date()) %>" />
<c:set var="lotName" value="${parkingDTO.parkingName}" />
<%@include file="lot-image.jspf" %>
<div class="page-head">
	<a class="small" href="${ctx}/parkinglist"><i class="bi bi-arrow-left"></i> All lots</a>
	<h1 class="mt-2">Book a spot</h1>
	<p>Bookings can run up to 10 hours. Your permits are checked against the lot when you book.</p>
</div>
<%@include file="businessMessage.jsp" %>
<div class="pp-two booking-layout">
	<sf:form cssClass="pp-card" method="post" action="${ctx}/addBooking" modelAttribute="form">
		<sf:input type="hidden" path="id" value="${form.id}" />
		<sf:input type="hidden" path="userId" value="${user.id}" />
		<sf:input type="hidden" path="firstName" value="${user.firstName}" />
		<sf:input type="hidden" path="lastName" value="${user.lastName}" />
		<sf:input type="hidden" path="email" value="${user.email}" />
		<sf:input type="hidden" path="phoneNumber" value="${user.phoneNumber}" />
		<sf:input type="hidden" path="parkingName" value="${parkingDTO.parkingName}" />
		<sf:errors path="*" element="div" cssClass="alert alert-danger py-2" />

		<label class="form-label" for="slotId">Slot</label>
		<c:choose>
			<c:when test="${empty slotList}"><div class="pp-empty mb-3">No open slots in this lot right now.</div></c:when>
			<c:otherwise>
				<select class="form-select mb-4" id="slotId" name="slotId">
					<c:forEach items="${slotList}" var="sl"><option value="${sl.id}">Slot ${sl.slot}</option></c:forEach>
				</select>
			</c:otherwise>
		</c:choose>
		<div class="row g-3">
			<div class="col-sm-6"><label class="form-label" for="fromBookingDate">From</label><sf:input type="date" class="form-control" id="fromBookingDate" path="fromBookingDate" min="${today}" /></div>
			<div class="col-sm-6"><label class="form-label" for="fromTime">Start time</label><sf:input type="time" class="form-control" id="fromTime" path="fromTime" /></div>
			<div class="col-sm-6"><label class="form-label" for="toBookingDate">To</label><sf:input type="date" class="form-control" id="toBookingDate" path="toBookingDate" min="${today}" /></div>
			<div class="col-sm-6"><label class="form-label" for="toTime">End time</label><sf:input type="time" class="form-control" id="toTime" path="toTime" /></div>
		</div>
		<button class="btn btn-primary mt-4 px-4" type="submit" ${empty slotList ? 'disabled' : ''}>Book it</button>
	</sf:form>
	<div class="pp-card lot-card">
		<c:if test="${not empty lotImage}"><img class="lot-photo" src="${ctx}/resources/image/${lotImage}" alt="Aerial photo of ${parkingDTO.parkingName}"></c:if>
		<div class="lot-body">
			<h2>${parkingDTO.parkingName}</h2>
			<p class="pp-muted"><i class="bi bi-geo-alt"></i> ${parkingDTO.address}</p>
			<p class="pp-muted"><i class="bi bi-p-square"></i> ${fn:length(slotList)} of ${parkingDTO.numberOfSlot} slots open</p>
			<form class="mt-3" method="post" action="${ctx}/addFavorite">
				<input type="hidden" name="area" value="${parkingDTO.parkingName}">
				<button class="btn btn-sm btn-secondary" type="submit"><i class="bi bi-star"></i> Save as favorite</button>
			</form>
		</div>
	</div>
</div>
