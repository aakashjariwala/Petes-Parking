<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<div class="page-head"><h1>Profile</h1><p>Your account, your cars and the permits you hold. Bookings check your permits against each lot.</p></div>
<%@include file="businessMessage.jsp" %>
<div class="pp-two profile-layout">
	<div>
		<form class="pp-card" method="post" action="${ctx}/addVehicle">
			<h2>Cars and permits</h2>
			<div class="row g-4">
			<div class="col-md-6">
				<div class="pp-section-title">Car 1</div>
				<div class="row g-2">
					<div class="col-6"><label class="form-label small" for="make1">Make</label><input class="form-control" id="make1" name="make1" value="${vehicle.make1}"></div>
					<div class="col-6"><label class="form-label small" for="model1">Model</label><input class="form-control" id="model1" name="model1" value="${vehicle.model1}"></div>
					<div class="col-6"><label class="form-label small" for="color1">Color</label><input class="form-control" id="color1" name="color1" value="${vehicle.color1}"></div>
					<div class="col-6"><label class="form-label small" for="license1">License plate</label><input class="form-control" id="license1" name="license1" value="${vehicle.license1}"></div>
				</div>
			</div>
			<div class="col-md-6">
				<div class="pp-section-title">Car 2</div>
				<div class="row g-2">
					<div class="col-6"><label class="form-label small" for="make2">Make</label><input class="form-control" id="make2" name="make2" value="${vehicle.make2}"></div>
					<div class="col-6"><label class="form-label small" for="model2">Model</label><input class="form-control" id="model2" name="model2" value="${vehicle.model2}"></div>
					<div class="col-6"><label class="form-label small" for="color2">Color</label><input class="form-control" id="color2" name="color2" value="${vehicle.color2}"></div>
					<div class="col-6"><label class="form-label small" for="license2">License plate</label><input class="form-control" id="license2" name="license2" value="${vehicle.license2}"></div>
				</div>
			</div>
			</div>
			<div class="pp-section-title mt-4">Permits you hold</div>
			<div class="d-flex flex-wrap gap-2">
				<input type="checkbox" class="btn-check" id="permitA" name="permitA" ${fn:contains(vehicle.permitA, 'on') ? 'checked' : ''}>
				<label class="btn btn-secondary btn-sm" for="permitA">A</label>
				<input type="checkbox" class="btn-check" id="permitB" name="permitB" ${fn:contains(vehicle.permitB, 'on') ? 'checked' : ''}>
				<label class="btn btn-secondary btn-sm" for="permitB">B</label>
				<input type="checkbox" class="btn-check" id="permitC" name="permitC" ${fn:contains(vehicle.permitC, 'on') ? 'checked' : ''}>
				<label class="btn btn-secondary btn-sm" for="permitC">C</label>
				<input type="checkbox" class="btn-check" id="permitCG" name="permitCG" ${fn:contains(vehicle.permitCG, 'on') ? 'checked' : ''}>
				<label class="btn btn-secondary btn-sm" for="permitCG">CG</label>
				<input type="checkbox" class="btn-check" id="permitR" name="permitR" ${fn:contains(vehicle.permitR, 'on') ? 'checked' : ''}>
				<label class="btn btn-secondary btn-sm" for="permitR">R</label>
				<input type="checkbox" class="btn-check" id="permitD" name="permitD" ${fn:contains(vehicle.permitD, 'on') ? 'checked' : ''}>
				<label class="btn btn-secondary btn-sm" for="permitD">D</label>
			</div>
			<button class="btn btn-primary mt-4" type="submit">Save changes</button>
		</form>
	</div>
	<div class="pp-card text-center">
		<c:choose>
			<c:when test="${not empty profilePic}"><img class="profile-photo" src="data:image/jpeg;base64,${profilePic}" alt="Profile photo"></c:when>
			<c:otherwise><div class="app-avatar profile-photo">${fn:substring(user.firstName, 0, 1)}${fn:substring(user.lastName, 0, 1)}</div></c:otherwise>
		</c:choose>
		<h2 class="mt-3 mb-0">${user.firstName} ${user.lastName}</h2>
		<p class="pp-muted">${user.email}</p>
		<div class="d-flex justify-content-center gap-4 my-3">
			<div><div class="pp-stat">${user.points}</div><div class="small pp-muted">points</div></div>
			<div><div class="pp-stat">${user.level}</div><div class="small pp-muted">level</div></div>
		</div>
		<c:if test="${nextLevelPoints > user.points}">
			<div class="progress mb-1" role="progressbar" aria-label="Progress to the next level" style="height: 8px"><div class="progress-bar" style="width: ${user.points * 100 / nextLevelPoints}%; background: var(--pp-gold)"></div></div>
			<div class="small pp-muted">${nextLevelPoints - user.points} points to level ${user.level + 1}</div>
		</c:if>
		<form class="mt-4 text-start" method="post" action="${ctx}/addProfilePic" enctype="multipart/form-data">
			<label class="form-label small" for="imageData">Change photo</label>
			<div class="input-group input-group-sm">
				<input class="form-control" type="file" id="imageData" name="imageData" accept="image/*" required>
				<button class="btn btn-secondary" type="submit">Upload</button>
			</div>
		</form>
	</div>
</div>
