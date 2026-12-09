<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="PER_PAGE" value="10" />
<c:set var="currentPage" value="${param.page ne null ? param.page : 1}" />
<c:set var="startIndex" value="${(currentPage - 1) * PER_PAGE}" />
<c:set var="total" value="${fn:length(leaderboardList)}" />
<c:set var="endIndex" value="${startIndex + PER_PAGE > total ? total : startIndex + PER_PAGE}" />
<div class="page-head">
	<h1>Leaderboard</h1>
	<p>Points come from booking, reporting bad parking and referring friends. Every level up earns a reward.</p>
</div>
<c:if test="${currentPage == 1 && total >= 3}">
<div class="podium">
	<c:forEach items="${leaderboardList}" var="u" begin="0" end="2" varStatus="s">
		<div class="pp-card podium-${s.count}">
			<div class="podium-rank">${s.count}</div>
			<div class="app-avatar podium-avatar">${fn:substring(u.firstName, 0, 1)}${fn:substring(u.lastName, 0, 1)}</div>
			<div class="fw-semibold">${u.firstName} ${u.lastName}</div>
			<div class="pp-stat">${u.points}</div>
			<div class="pp-muted small">points &middot; level ${u.level}</div>
		</div>
	</c:forEach>
</div>
</c:if>
<div class="table-wrap">
<table class="table">
	<thead><tr><th style="width: 80px">Rank</th><th>Driver</th><th>Level</th><th class="text-end">Points</th></tr></thead>
	<tbody>
	<c:forEach items="${leaderboardList}" var="u" varStatus="s" begin="${startIndex}" end="${endIndex - 1}">
		<%-- status.count restarts at 1 on every page, so add the page offset. The old page added it to status.index, which already includes it. --%>
		<tr class="${u.email == sessionScope.user.email ? 'is-me' : ''}">
			<td class="fw-semibold">${startIndex + s.count}</td>
			<td>${u.firstName} ${u.lastName}<c:if test="${u.email == sessionScope.user.email}"> <span class="pp-badge gold ms-1">You</span></c:if></td>
			<td>${u.level}</td>
			<td class="text-end fw-semibold">${u.points}</td>
		</tr>
	</c:forEach>
	</tbody>
</table>
</div>
<c:if test="${total > PER_PAGE}">
<div class="d-flex justify-content-between mt-3">
	<a class="btn btn-secondary ${currentPage == 1 ? 'disabled' : ''}" href="${ctx}/leaderboard?page=${currentPage - 1}"><i class="bi bi-arrow-left"></i> Previous</a>
	<a class="btn btn-secondary ${endIndex == total ? 'disabled' : ''}" href="${ctx}/leaderboard?page=${currentPage + 1}">Next <i class="bi bi-arrow-right"></i></a>
</div>
</c:if>
