<%@ taglib uri="http://tiles.apache.org/tags-tiles" prefix="tiles"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<title><tiles:getAsString name="title" /> &middot; Pete's Parking</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="icon" href="${pageContext.request.contextPath}/resources/image/pp-mark.svg" type="image/svg+xml">
<%-- The theme is chosen in Settings and kept in this browser. Set it before anything draws. --%>
<script>document.documentElement.setAttribute('data-bs-theme', localStorage.getItem('themePreference') === 'dark' ? 'dark' : 'light');</script>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<%-- One copy of each library for every page. Pages used to load their own Bootstrap and jQuery
     versions on top of these, which broke each other's styles and the date pickers. --%>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="https://code.jquery.com/ui/1.13.2/jquery-ui.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" defer></script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/app.css">
</head>
<body class="app">
	<tiles:insertAttribute name="header" />
	<main class="app-main">
		<tiles:insertAttribute name="body" />
	</main>
	<tiles:insertAttribute name="footer" />
</body>
</html>
