<%@taglib uri="http://www.springframework.org/tags/form" prefix="sf"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@taglib uri="http://www.springframework.org/tags" prefix="s"%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="admin" value="${sessionScope.user.userRole == 'Admin'}" />
<div class="page-head d-flex flex-wrap justify-content-between align-items-end gap-3">
	<div>
		<h1>${admin ? 'Bookings' : 'My bookings'}</h1>
		<p>${admin ? 'Every booking request. Approve, decline or cancel, and send payment requests.' : 'Your reservations and what you still owe.'}</p>
	</div>
	<c:if test="${!admin}"><a class="btn btn-primary" href="${ctx}/parkinglist"><i class="bi bi-plus-lg"></i> New booking</a></c:if>
</div>
<%@include file="businessMessage.jsp"%>
<c:choose>
<c:when test="${empty list}"><div class="pp-empty">No bookings yet.</div></c:when>
<c:otherwise>
<div class="table-wrap">
<table class="table">
	<thead>
		<tr>
			<c:if test="${admin}"><th>Driver</th></c:if>
			<th>Lot</th>
			<th>Slot</th>
			<th>From</th>
			<th>To</th>
			<th>Status</th>
			<th class="text-end">${admin ? 'Actions' : 'Payment'}</th>
		</tr>
	</thead>
	<tbody>
	<c:forEach items="${list}" var="li">
		<tr>
			<c:if test="${admin}"><td><div class="fw-semibold">${li.firstName} ${li.lastName}</div><div class="small pp-muted">${li.email} &middot; ${li.phoneNumber}</div></td></c:if>
			<td class="fw-semibold">${li.parkingName}</td>
			<td>${li.slot}</td>
			<td><fmt:formatDate value="${li.fromBookingDate}" pattern="EEE, MMM d" /><div class="small pp-muted">${li.fromTime}</div></td>
			<td><fmt:formatDate value="${li.toBookingDate}" pattern="EEE, MMM d" /><div class="small pp-muted">${li.toTime}</div></td>
			<td>
				<c:choose>
					<c:when test="${empty li.reqstatus}"><span class="pp-badge">Pending</span></c:when>
					<c:when test="${li.reqstatus == 'Approved' || li.reqstatus == 'Approve'}"><span class="pp-badge ok">${li.reqstatus}</span></c:when>
					<c:when test="${li.reqstatus == 'Declined' || li.reqstatus == 'Decline' || li.reqstatus == 'Cancelled' || li.reqstatus == 'Cancel'}"><span class="pp-badge bad">${li.reqstatus}</span></c:when>
					<c:otherwise><span class="pp-badge">${li.reqstatus}</span></c:otherwise>
				</c:choose>
			</td>
			<td class="text-end">
				<c:choose>
					<c:when test="${admin}">
						<div class="d-flex gap-2 justify-content-end flex-wrap">
							<a class="btn btn-sm btn-primary" href="${ctx}/approveReq?id=${li.id}">Approve</a>
							<a class="btn btn-sm btn-secondary" href="${ctx}/declineReq?id=${li.id}">Decline</a>
							<a class="btn btn-sm btn-secondary" href="${ctx}/userCancel?id=${li.id}">Cancel</a>
						</div>
						<c:choose>
							<c:when test="${li.paymentStatus != 'Paid'}">
								<sf:form method="post" action="${ctx}/paymentRequest" modelAttribute="form" cssClass="d-flex gap-2 justify-content-end mt-2">
									<s:bind path="amount"><sf:errors path="${status.expression}" cssClass="text-danger small" /></s:bind>
									<sf:input type="text" class="form-control form-control-sm" path="amount" placeholder="Amount" style="max-width: 110px" />
									<sf:input type="hidden" path="userId" value="${li.userId}" />
									<input class="btn btn-sm btn-secondary" type="submit" name="payment" value="Request payment">
								</sf:form>
							</c:when>
							<c:otherwise><div class="mt-2"><span class="pp-badge ok">Paid</span></div></c:otherwise>
						</c:choose>
					</c:when>
					<c:when test="${li.paymentStatus != 'Paid'}">
						<a class="btn btn-sm btn-primary" href="${ctx}/payment?id=${li.id}">Pay ${paymentRequestDTO.amount}</a>
					</c:when>
					<c:otherwise><span class="pp-badge ok"><i class="bi bi-check2"></i> Paid</span></c:otherwise>
				</c:choose>
			</td>
		</tr>
	</c:forEach>
	</tbody>
</table>
</div>
</c:otherwise>
</c:choose>
