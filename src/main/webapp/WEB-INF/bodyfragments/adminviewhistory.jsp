<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

    <div class="legacy-page">
<%--
  Created by IntelliJ IDEA.
  User: maxfuligni
  Date: 3/3/23
  Time: 3:22 PM
  To change this template use File | Settings | File Templates.
--%>






<div id="admin-box">
    <h2>View History</h2>

    <div>

        <c:if test="${not empty dateList}">
        <ul>
            <c:forEach items="${dateList}" var="dateList">
                <li> ${dateList}
                </li>
            </c:forEach>
        </ul>
    </div>
    </c:if>

        <a href="/PeteParkingMgt/adminview">

        <input type="submit" id="back-button" value="Back to Admin View">
        </a>
    </div>


</div>
</div>
