<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<div class="page-head">
	<h1>Payments</h1>
	<p>What you've paid for parking.</p>
</div>
<%@include file="businessMessage.jsp" %>
<c:choose>
<c:when test="${empty list}"><div class="pp-empty">No payments yet. Paid bookings show up here.</div></c:when>
<c:otherwise>
<div class="table-wrap">
<table class="table">
	<thead><tr><th>Card</th><th>Name on card</th><th>Expires</th><th class="text-end">Amount</th></tr></thead>
	<tbody>
	<c:forEach items="${list}" var="li">
		<c:set var="cardLen" value="${fn:length(li.cardNumber)}" />
		<tr>
			<%-- Only the last four digits. This page used to print the whole card number. --%>
			<td><i class="bi bi-credit-card me-2 pp-muted"></i>&bull;&bull;&bull;&bull; ${cardLen > 4 ? fn:substring(li.cardNumber, cardLen - 4, cardLen) : li.cardNumber}</td>
			<td>${li.nameOnCard}</td>
			<td>${li.expireDate}</td>
			<td class="text-end fw-semibold">&#36;${li.totalPrice}</td>
		</tr>
	</c:forEach>
	</tbody>
</table>
</div>
</c:otherwise>
</c:choose>
