<div class="legacy-page">
<div class="container">
  <img  class = "logo" src="${pageContext.request.contextPath}/resources/image/Petes-Parking-logo.png" alt="" />
  <h1>Need Help?</h1>
  <form action="" method="post">

<%--    <input type="text" id="question" name="question" placeholder="Explain your issues or ask a question here" required>--%>

    </form>
    <form action="mailto:petesparkingapp@gmail.com" method="post">
      <label for="email">You can contact us by sending an email about your issues. We will respond within 3 business days.</label>
      <input type="email" id="email" name="email" placeholder="Enter your email address here" required>
      <input type="text" id="message" name="message" placeholder="Explain your issues or ask a question here"><br>

    <a href="${pageContext.request.contextPath}/emailsent">
        <button type="button" >Submit</button>
    </a>

   </form>
    <a href="${pageContext.request.contextPath}/login">
        <button type="button" >Cancel</button>
    </a>
</div>
</div>
