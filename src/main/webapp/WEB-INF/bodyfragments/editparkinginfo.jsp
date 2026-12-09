<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="legacy-page">
```



<div id="container">
  <h1 id="header-line">Edit Parking Information</h1>
  <div class="row">
    <div class="col-md-12">
      <form action="" method="POST" id="userForm">
        <input type="hidden" name="selectedUserId" id="selectedUserId">
        
        <div class="list-area">
          <table class="table table-striped">
            <thead>
            <tr>
              <th>Parking Area</th>
              <th>Action</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${parkingAreas}" var="area" varStatus="status">
              <tr>
                <td>${area}</td>
                <td>
                  <a  href="${pageContext.request.contextPath}/admin/parkingArea=${area}" class="button" >Edit</a>
                </td>
              </tr>
            </c:forEach>
            </tbody>
          </table>
        </div>
      </form>
      <a href="${pageContext.request.contextPath}/adminview">
        <button class="button" >Back</button>
      </a>
    </div>
  </div>
</div>
</div>
