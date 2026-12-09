<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="legacy-page">
<div class="container">
  <a href="${pageContext.request.contextPath}/login">
    <p id="return" href="/login">< Return to login page</p><br><br>
  </a>
  <h1>Forgot Password?</h1>
  <form action="" method="post" onsubmit="event.preventDefault(); showPopup();">
    <label for="email">Please enter the email associated with your Pete's Parking account below to reset your password.</label><br>
    <input type="email" id="email" name="email" placeholder="Enter email here" required><br>
    <button type="submit" id="submit">Submit</button>
  </form>
</div>
<!-- Popup HTML -->
<div id="popup" class="popup">
  <br><br><p>Verification email sent!</p><br>
  <button id="close-button" type="button">Close</button>
</div>
<script>
  const submitButton = document.getElementById("submit");
  const closeButton = document.getElementById("close-button");

  submitButton.addEventListener("click", () => {
    // Show the popup
    popup.style.display = "block";
  });

  closeButton.addEventListener("click", () => {
    // Hide the popup
    popup.style.display = "none";
    window.location.href = "${pageContext.request.contextPath}/resetpassword";
  });
</script>
</div>
