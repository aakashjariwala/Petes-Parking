<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<div class="legacy-page">
<h1>${myFriend.firstName} ${myFriend.lastName}'s Profile</h1>
<div class="container">
    <h2>Personal Information</h2>
    <div class="info">
        <strong>Name:</strong> ${myFriend.firstName} ${myFriend.lastName}
    </div>
    <div class="info">
        <strong>Email:</strong> ${myFriend.email}
    </div>
    <div class="info">
        <strong>Phone Number:</strong> ${myFriend.phoneNumber}
    </div>
    <div class="info">
        <strong>Birthday:</strong> ${myFriend.dob}
    </div>
    <div class="info">
        <strong>Gender:</strong> ${myFriend.gender}
    </div>
    <div class="info">
        <strong>Points:</strong> ${myFriend.points}
    </div>
    <div class="info">
        <strong>Level:</strong> ${myFriend.level}
    </div>
    <a href="/PeteParkingMgt/parkingpals" class="btn">Return to Parking Pals</a>
</div>
</div>
