<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@page isELIgnored="false"%>
<c:if test="${success != null}"><div class="alert alert-success py-2" role="status">${success}</div></c:if>
<c:if test="${success2 != null}"><div class="alert alert-success py-2" role="status">${success2}</div></c:if>
<c:if test="${success3 != null}"><div class="alert alert-success py-2" role="status">${success3}</div></c:if>
<c:if test="${error != null}"><div class="alert alert-danger py-2" role="alert">${error}</div></c:if>
