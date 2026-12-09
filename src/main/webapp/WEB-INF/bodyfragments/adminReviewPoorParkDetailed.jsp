<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="legacy-page">
<h1>Poor Parking Report</h1>
<div class="container">
  <form class="container2" method="post" id="poorParkDismissForm" action="${pageContext.request.contextPath}/admin/deletePoorParkReport/${report.id}">
   <input type="hidden" id="reportedEmail" value="${report.reporterEmail}">
    <p><label>Report Date:</label> ${report.reportDate}</p>
    <p><label>Reporter Email:</label> ${report.reporterEmail}</p>
    <p><label>Parking Lot:</label> ${report.parkingLot}</p>
    <p><label>License Plate:</label> ${report.licensePlate}</p>
    <p><label>Description:</label> ${report.description}</p>
    <img src="data:image/jpeg;base64,${reportImage}" alt="Report Image"><br>
    <button type="submit">Dismiss Report</button>
  </form>
<<<<<<< HEAD
      <form action="${pageContext.request.contextPath}/bookinglist" method="get">
    <button type="submit">Fine/Ticket</button>
  </form>
=======
    <form action="${pageContext.request.contextPath}/admin/awardPoints" method="post">
        <input type="hidden" name="reportedEmail" value="${report.reporterEmail}">

        <button type="submit">Award Points</button>
    </form>
    <form action="${pageContext.request.contextPath}/admin/deductPoints" method="post">
        <input type="hidden" name="reportedEmail" value="${report.reporterEmail}">
        <button type="submit" >Deduct Points</button>
    </form>
>>>>>>> 3dda81a9c1d86c771bd5d7246e29f533e029edeb
  <form action="${pageContext.request.contextPath}/admin/backToPoorParkReport" method="post">
    <button type="submit">Back</button>
  </form>
    <button class="btn btn-warning" id="remove-priv">Remove reporting privileges</button>
</div>
<script>
  // Add click event listeners for buttons
  $('#remove-priv').on('click', function() {
    console.log("here! clicked remove button")
    let selectedEmail = $('#reportedEmail').val();

    window.location.href = `${pageContext.request.contextPath}/admin/removeReportPriv/` + selectedEmail;
  });
</script>
</div>
