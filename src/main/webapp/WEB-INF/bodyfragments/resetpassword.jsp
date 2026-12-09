<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="legacy-page">
<div class="container">
  <h1>Reset Password</h1><br>
  <form action="" method="post" onsubmit="event.preventDefault(); showPopup();">
    <label for="password1">Please enter a new password.</label>
    <input type="password" id="password1" name="password1" placeholder="Enter new password here" required><br>
    <label for="password2">Please re-enter your password.</label>
    <input type="password" id="password2" name="password2" placeholder="Re-enter password here" required><br>
    <button type="submit" id="submit">Submit</button>
  </form>
</div>
<!-- Popup HTML -->
<div id="popup" class="popup">
  <br><br><p>Password has been reset!</p><br>
  <button id="close-button" type="button">Close</button>
</div>
<script>
  const password1Input = document.getElementById("password1");
  const password2Input = document.getElementById("password2");
  const submitButton = document.getElementById("submit");
  const closeButton = document.getElementById("close-button");

  submitButton.addEventListener("click", () => {
    // If the two passwords don't match, prevent the form submission
    if (password1Input.value !== password2Input.value) {
      event.preventDefault();
      alert("The two passwords must match.");
    } else {
      // Show the popup
      popup.style.display = "block";
    }
  });

  closeButton.addEventListener("click", () => {
    // Hide the popup
    popup.style.display = "none";
    window.location.href = "${pageContext.request.contextPath}/login";
  });
</script>
</div>
