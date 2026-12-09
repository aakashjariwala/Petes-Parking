<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<div class="page-head"><h1>Confirm with points</h1><p>Booking ahead of time is paid for with points.</p></div>
<div class="pp-two">
	<div class="pp-card">
		<h2>${parkingName}</h2>
		<dl class="summary">
			<dt>From</dt><dd>${fromBookingDate} at ${fromTime}</dd>
			<dt>To</dt><dd>${toBookingDate} at ${toTime}</dd>
			<dt>Cost</dt><dd>${requiredPoints} points</dd>
			<dt>You have</dt><dd>${userPoints} points</dd>
		</dl>
	</div>
	<div class="pp-card">
		<c:choose>
			<c:when test="${userPoints >= requiredPoints}">
				<div class="pp-stat">${userPoints - requiredPoints}</div>
				<p class="pp-muted">points left after this booking</p>
				<form action="${ctx}/booking/confirmPayment" method="post">
			<input type="hidden" name="firstName" value="${firstName}">
			<input type="hidden" name="lastName" value="${lastName}">
			<input type="hidden" name="email" value="${email}">
			<input type="hidden" name="phoneNumber" value="${phoneNumber}">
			<input type="hidden" name="parkingName" value="${parkingName}">
			<input type="hidden" name="slotId" value="${slotId}">
			<input type="hidden" name="fromBookingDate" value="${fromBookingDate}">
			<input type="hidden" name="toBookingDate" value="${toBookingDate}">
			<input type="hidden" name="fromTime" value="${fromTime}">
			<input type="hidden" name="toTime" value="${toTime}">
					<input type="hidden" name="cost" value="${requiredPoints}">
					<button class="btn btn-primary w-100 mb-2" type="submit">Confirm booking</button>
					<a class="btn btn-secondary w-100" href="${ctx}/parkinglist">Cancel</a>
				</form>
			</c:when>
			<c:otherwise>
				<div class="alert alert-warning">You need ${requiredPoints - userPoints} more points to book this ahead of time.</div>
				<a class="btn btn-secondary w-100" href="${ctx}/parkinglist">Back to lots</a>
			</c:otherwise>
		</c:choose>
	</div>
</div>
