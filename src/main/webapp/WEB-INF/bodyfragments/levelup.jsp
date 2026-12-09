<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="legacy-page">
<div class="legacy-page">
<%--
  Created by IntelliJ IDEA.
  User: maxfuligni
  Date: 3/25/23
  Time: 1:07 AM
  To change this template use File | Settings | File Templates.
--%>




<<div id="overlay"></div>
<div id="popup">
    <button id="close-btn">&times;</button>
    <h2>Congratulations!</h2>
    <p>You've reached level ${level}!</p>
    <p>You need ${pointsToNext} points for the next level.</p>
</div>

<script>
    function showPopup() {
        document.getElementById('overlay').style.display = 'block';
        document.getElementById('popup').style.display = 'block';
    }

    document.getElementById('close-btn').addEventListener('click', function() {
        document.getElementById('overlay').style.display = 'none';
        document.getElementById('popup').style.display = 'none';
        window.location.href = "${pageContext.request.contextPath}/profile";
    });
</script>

<script>
    // Execute when the page is loaded
    document.addEventListener('DOMContentLoaded', function() {
        // Check if the user has leveled up
        <% if (Boolean.TRUE.equals(request.getAttribute("levelUp"))) { %>
        showPopup();
        <% } %>
    });
</script>
</div>
</div>
