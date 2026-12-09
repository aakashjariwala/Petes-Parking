<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="legacy-page">
<div class="container">
    <c:if test="${not empty error}">
        <div class="alert alert-error" role="alert">
                ${error}
        </div>
    </c:if>
    <h1>Expiration Report</h1>
    <p>Please enter information about a car that is still in a spot after its timer has expired. We will review the report as soon as possible and reward points for correct reports.</p>
    <input type="hidden" id="hasPermission" value="${hasPermission}">

    <form method="post" action="${pageContext.request.contextPath}/submitExpReport" enctype="multipart/form-data">

        <label for="licensePlate">License Plate:</label>
        <input class="license" type="text" id="licensePlate" name="licensePlate" placeholder="License Plate"><br>

        <label for="parkingLot">Parking Lot:</label>
        <select name="parkingLot" id="parkingLot" placeholder="Parking Lot">
            <option value="COREC Parking Lot">COREC Parking Lot</option>
            <option value="McCutcheon Dr. Parking Garage">McCutcheon Dr. Parking Garage</option>
            <option value="Grant St. Parking Garage">Grant St. Parking Garage</option>
            <option value="University St. Parking Garage">University St. Parking Garage</option>
            <option value="Ross-Ade Stadium Parking Lot">Ross-Ade Stadium Parking Lot</option>
            <option value="Northwestern St. Parking Garage">Northwestern St. Parking Garage</option>
        </select><br>

        <label for="description">Description:</label>
        <input class="desc" type="text" id="description" name="description" placeholder="Enter description here."><br>
            <label for="imageData">Image:</label>
            <input class="image" type="file" id="imageData" name="imageData" accept="image/*"><br>
    <button type="file" id="image-input" style="display: none;" onchange="handleImageSelect(event)"/><br>

    <button type="button" class="save-button", id="save-button">Submit</button>
    <a href="${pageContext.request.contextPath}/main">
        <button type="button">Cancel</button>
    </a>
        <div class="confirmed-popup" id="confirmed-popup">
            <div class="text">
                <p3>Report Submitted.</p3>
            </div>
            <button class="submit", type="submit" id="submit">Close</button>
        </div>
    </form>
</div>
<script>
    const saveButton = document.getElementById("save-button");
    const closeButton = document.getElementById("submit");
    const popup = document.getElementById("confirmed-popup");
    let permission = document.getElementById("hasPermission").value;
    console.log('Permission ', permission)

    saveButton.addEventListener("click", () => {
        if (permission === 'false') {
            console.log(`here! 1`)
            document.location.href = "${pageContext.request.contextPath}/noPermissionExpReport";

        } else {
            popup.style.display = "block";
            console.log(`here! 2`)
        }
    });

    closeButton.addEventListener("click", () => {
        popup.style.display = "none";
        document.location.href = "${pageContext.request.contextPath}/main";
    });
</script>
</div>
