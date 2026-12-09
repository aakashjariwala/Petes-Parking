<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pete's Parking</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/map.css">
</head>
<body>


<div class="page-head d-flex flex-wrap justify-content-between align-items-end gap-3">
    <div>
        <h1>Campus map</h1>
        <p>Click a lot to see its permits and hours, book a spot or save it as a favorite. Drag to pan, scroll to zoom.</p>
    </div>
    <div class="map-legend"><span><i class="dot free"></i>Plenty of room</span><span><i class="dot busy"></i>Filling up</span><span><i class="dot full"></i>Nearly full</span></div>
</div>
<div class="zoom_outer map-card">
    <div id="zoom">
        <button class="corecbutton", data-occupancy="${corecOccupancy}", href="#", onclick="show('corec-popup')">CRL</button>
        <button class="nwbutton", data-occupancy="${northwesternOccupancy}", href="#", onclick="show('nw-popup')">NWG</button>
        <button class="univbutton", data-occupancy="${universityOccupancy}", href="#", onclick="show('univ-popup')">USG</button>
        <button class="rossbutton", data-occupancy="${rossadeOccupancy}", href="#", onclick="show('rossade-popup')">RAL</button>
        <button class="mccutchbutton", data-occupancy="${mccutcheonOccupancy}" ,href="#", onclick="show('mccutch-popup')">MCG</button>
        <button class="grantbutton", data-occupancy="${grantOccupancy}", href="#", onclick="show('grant-popup')">GSG</button>
        <img src="${pageContext.request.contextPath}/resources/image/map.PNG" alt="Map of Purdue's campus with the six parking lots marked">
    </div>
</div>
<%--////////////////////////////////////////////////////////////////////////////////////////////////////////////////--%>
<div class="corec-popup" id="corec-popup" data-fav="${favorites}">
    <ol></ol><div class="inside">
    <div class="parkingLot">
        <div class="lotImage">
            <img src="${pageContext.request.contextPath}/resources/image/corec-lot.png" width="350" height="350" alt=""/>
        </div>
        <h2 style="text-align: center">${corecName}</h2>
        <p style="text-align: center"> ${corecAddress}</p>
        <div class="details">
            <div class="permits">
                <div class="permit_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/permit-image.png" height="50" alt=""/>
                </div>
                <p style="padding-top: 15px">A, B, and C Permits Required</p>
            </div>
            <div class="hours">
                <div class="hours_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/hours-image.png" height="50" alt=""/>
                </div>
                <p style="padding-top: 15px">Permits Required 8am-5pm</p>
            </div>
            <div class="spots">
                <div class="spots_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/car-image.png" height="40" alt=""/>
                </div>
                <p style="padding-top: 10px">100 Total Spots</p>
            </div>
        </div>
    </div>

    <c:if test="${sessionScope.user.userRole == 'Student'}">

        <a href="${pageContext.request.contextPath}/parkinglist">
            <button class="reserve-button">Book a spot</button>
        </a>
    </c:if>
    <body onload="checkFavs()"></body>
    <form method = "post" action="${pageContext.request.contextPath}/addFavorite" style="display: inline-block;">
        <input type="hidden" name="area" value="Corec Parking Lot">
        <button class="favBtn" onclick="favoriteCorec()" type="submit">Save as favorite</button>
    </form>

    <img src="${pageContext.request.contextPath}/resources/image/StarIcon.png" id="corecStar" alt="" width="50" height="50" style="display: inline-block; float: right; margin-right: 15px; margin-top: 35px; vertical-align: top;">
    <button class="close", href="#", onclick="hide('corec-popup')">Close</button>
</div>
</div>
<%--////////////////////////////////////////////////////////////////////////////////////////////////////////////////--%>
<div class="mccutch-popup" id="mccutch-popup" data-fav="${favorites}">
    <ol></ol><div class="inside">
    <div class="parkingLot">
        <div class="lotImage">
            <img src="${pageContext.request.contextPath}/resources/image/mccutcheon-lot.png" width="350" height="350" alt=""/>
        </div>
        <h2 style="text-align: center">${mccutcheonName}</h2>
        <p style="text-align: center"> ${mccutcheonAddress}</p>
        <div class="details">
            <div class="permits">
                <div class="permit_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/permit-image.png" height="50" alt=""/>
                </div>
                <p style="padding-top: 15px">Residence Hall Permits Required</p>
            </div>
            <div class="hours">
                <div class="hours_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/hours-image.png" height="50" alt=""/>
                </div>
                <p style="padding-top: 15px">Permits Required 8am-5pm</p>
            </div>
            <div class="spots">
                <div class="spots_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/car-image.png" height="40" alt=""/>
                </div>
                <p style="padding-top: 10px">500 Total Spots</p>
            </div>
        </div>
    </div>
    <c:if test="${sessionScope.user.userRole == 'Student'}">

        <a href="${pageContext.request.contextPath}/parkinglist">
            <button class="reserve-button">Book a spot</button>
        </a>
    </c:if>
    <form method = "post" action="${pageContext.request.contextPath}/addFavorite" style="display: inline-block;">
        <input type="hidden" name="area" value="McCutcheon Drive Parking Garage">
        <button class="favBtn" onclick="favoriteMcCutch()" type="submit">Save as favorite</button>
    </form>

    <img src="${pageContext.request.contextPath}/resources/image/StarIcon.png" id="mccutchStar" alt="" width="50" height="50" style="display: inline-block; float: right; margin-right: 15px; margin-top: 35px; vertical-align: top;">
    <button class="close", href="#", onclick="hide('mccutch-popup')">Close</button>
</div>
</div>
<%--////////////////////////////////////////////////////////////////////////////////////////////////////////////////--%>
<div class="rossade-popup" id="rossade-popup" data-fav="${favorites}">
    <ol></ol><div class="inside">
    <div class="parkingLot">
        <div class="lotImage">
            <img src="${pageContext.request.contextPath}/resources/image/rossade-lot.png" width="350" height="350" alt=""/>
        </div>
        <h2 style="text-align: center">${rossadeName}</h2>
        <p style="text-align: center"> ${rossadeAddress}</p>
        <div class="details">
            <div class="permits">
                <div class="permit_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/permit-image.png" height="50" alt=""/>
                </div>
                <p style="padding-top: 15px">A, B, and C Permits Required</p>
            </div>
            <div class="hours">
                <div class="hours_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/hours-image.png" height="50" alt=""/>
                </div>
                <p style="padding-top: 15px">Permits Required 8am-5pm</p>
            </div>
            <div class="spots">
                <div class="spots_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/car-image.png" height="40" alt=""/>
                </div>
                <p style="padding-top: 10px">300 Total Spots</p>
            </div>
        </div>
    </div>
    <c:if test="${sessionScope.user.userRole == 'Student'}">

        <a href="${pageContext.request.contextPath}/parkinglist">
            <button class="reserve-button">Book a spot</button>
        </a>
    </c:if>
    <form method = "post" action="${pageContext.request.contextPath}/addFavorite" style="display: inline-block;">
        <input type="hidden" name="area" value="Ross-Ade Stadium Parking Lot">
        <button class="favBtn" onclick="favoriteRossAde()" type="submit">Save as favorite</button>
    </form>

    <img src="${pageContext.request.contextPath}/resources/image/StarIcon.png" id="rossadeStar" alt="" width="50" height="50" style="display: inline-block; float: right; margin-right: 15px; margin-top: 35px; vertical-align: top;">
    <button class="close", href="#", onclick="hide('rossade-popup')">Close</button>
</div>
</div>
<%--////////////////////////////////////////////////////////////////////////////////////////////////////////////////--%>
<div class="nw-popup" id="nw-popup" data-fav="${favorites}">
    <ol></ol><div class="inside">
    <div class="parkingLot">
        <div class="lotImage">
            <img src="${pageContext.request.contextPath}/resources/image/nw-lot.png" width="350" height="350" alt=""/>
        </div>
        <h2 style="text-align: center">${northwesternName}</h2>
        <p style="text-align: center"> ${northwesternAddress}</p>
        <div class="details">
            <div class="permits">
                <div class="permit_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/permit-image.png" height="50" alt=""/>
                </div>
                <p style="padding-top: 15px">A and C Garage Permits Required</p>
            </div>
            <div class="hours">
                <div class="hours_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/hours-image.png" height="50" alt=""/>
                </div>
                <p style="padding-top: 15px">Permits Required 8am-5pm</p>
            </div>
            <div class="spots">
                <div class="spots_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/car-image.png" height="40" alt=""/>
                </div>
                <p style="padding-top: 10px">750 Total Spots</p>
            </div>
        </div>
    </div>
    <c:if test="${sessionScope.user.userRole == 'Student'}">

        <a href="${pageContext.request.contextPath}/parkinglist">
            <button class="reserve-button">Book a spot</button>
        </a>
    </c:if>
    <form method = "post" action="${pageContext.request.contextPath}/addFavorite" style="display: inline-block;">
        <input type="hidden" name="area" value="Northwestern St. Parking Garage">
        <button class="favBtn" onclick="favoriteNW()" type="submit">Save as favorite</button>
    </form>

    <img src="${pageContext.request.contextPath}/resources/image/StarIcon.png" id="nwStar" alt="" width="50" height="50" style="display: inline-block; float: right; margin-right: 15px; margin-top: 35px; vertical-align: top;">
    <button class="close", href="#", onclick="hide('nw-popup')">Close</button>
</div>
</div>
<%--////////////////////////////////////////////////////////////////////////////////////////////////////////////////--%>
<div class="univ-popup" id="univ-popup" data-fav="${favorites}">
    <ol></ol><div class="inside">
    <div class="parkingLot">
        <div class="lotImage">
            <img src="${pageContext.request.contextPath}/resources/image/univ-lot.png" width="350" height="350" alt=""/>
        </div>
        <h2 style="text-align: center">${universityName}</h2>
        <p style="text-align: center"> ${universityAddress}</p>
        <div class="details">
            <div class="permits">
                <div class="permit_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/permit-image.png" height="50" alt=""/>
                </div>
                <p style="padding-top: 15px">A and C Garage Permits Required</p>
            </div>
            <div class="hours">
                <div class="hours_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/hours-image.png" height="50" alt=""/>
                </div>
                <p style="padding-top: 15px">Permits Required 8am-5pm</p>
            </div>
            <div class="spots">
                <div class="spots_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/car-image.png" height="40" alt=""/>
                </div>
                <p style="padding-top: 10px">500 Total Spots</p>
            </div>
        </div>
    </div>
    <c:if test="${sessionScope.user.userRole == 'Student'}">

        <a href="${pageContext.request.contextPath}/parkinglist">
            <button class="reserve-button">Book a spot</button>
        </a>
    </c:if>
    <form method = "post" action="${pageContext.request.contextPath}/addFavorite" style="display: inline-block;">
        <input type="hidden" name="area" value="University St. Parking Garage">
        <button class="favBtn" onclick="favoriteUniv()" type="submit">Save as favorite</button>
    </form>

    <img src="${pageContext.request.contextPath}/resources/image/StarIcon.png" id="univStar" alt="" width="50" height="50" style="display: inline-block; float: right; margin-right: 15px; margin-top: 35px; vertical-align: top;">
    <button class="close", href="#", onclick="hide('univ-popup')">Close</button>
</div>
</div>
<%--////////////////////////////////////////////////////////////////////////////////////////////////////////////////--%>
<div class="grant-popup" id="grant-popup" data-fav="${favorites}">
    <ol></ol><div class="inside">
    <div class="parkingLot">
        <div class="lotImage">
            <img src="${pageContext.request.contextPath}/resources/image/grant-lot.png" width="350" height="350" alt=""/>
        </div>
        <h2 style="text-align: center">${grantName}</h2>
        <p style="text-align: center"> ${grantAddress}</p>
        <div class="details">
            <div class="permits">
                <div class="permit_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/permit-image.png" height="50" alt=""/>
                </div>
                <p style="padding-top: 15px">No Permits Required</p>
            </div>
            <div class="hours">
                <div class="hours_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/hours-image.png" height="50" alt=""/>
                </div>
                <p style="padding-top: 15px">Permits Required 8am-5pm</p>
            </div>
            <div class="spots">
                <div class="spots_pic">
                    <img src="${pageContext.request.contextPath}/resources/image/car-image.png" height="40" alt=""/>
                </div>
                <p style="padding-top: 10px">500 Total Spots</p>
            </div>
        </div>
    </div>
    <c:if test="${sessionScope.user.userRole == 'Student'}">
        <a href="${pageContext.request.contextPath}/parkinglist">
            <button class="reserve-button">Book a spot</button>
        </a>
    </c:if>
    <form method = "post" action="${pageContext.request.contextPath}/addFavorite" style="display: inline-block;">
        <input type="hidden" name="area" value="Grant St. Parking Garage">
        <button class="favBtn" onclick="favoriteGrant()" type="submit">Save as favorite</button>
    </form>

    <img src="${pageContext.request.contextPath}/resources/image/StarIcon.png" id="grantStar" alt="" width="50" height="50" style="display: inline-block; float: right; margin-right: 15px; margin-top: 35px; vertical-align: top;">
    <button class="close", href="#", onclick="hide('grant-popup')">Close</button>
</div>
</div>
<%--////////////////////////////////////////////////////////////////////////////////////////////////////////////////--%>




<script>
    <%--var corecOccupancy = ${corecOccupancy};--%>
    <%--var nwOccupancy = ${northwesternOccupancy};--%>
    <%--var rosseAdeOccupancy = ${rosseadeOccupancy};--%>
    <%--var mccutcheonOccupancy = ${mccutcheonOccupancy};--%>
    <%--var grantOccupancy = ${grantOccupancy};--%>
    <%--var universityOccupancy = ${universityOccupancy};--%>


    // function calculateColor(occupancy) {
    //     var offset = 10; // You can adjust this value to control the brightness of the colors
    //     var red = Math.round(occupancy * (255 - offset) + offset);
    //     var green = Math.round((1 - occupancy) * (255 - offset) + offset);
    //     var color = "#" + red.toString(16).padStart(2, "0") + green.toString(16).padStart(2, "0") + "00";
    //     return color;
    // }

    function calculateColor(occupancy) {
        var baseOffset = 55; // Controls the minimum brightness of the colors
        var colorRange = 160; // Controls the range of the colors

        var red = Math.round(occupancy * colorRange + baseOffset);
        var green = Math.round((1 - occupancy) * colorRange + baseOffset);

        var color = "#" + red.toString(16).padStart(2, "0") + green.toString(16).padStart(2, "0") + "00";
        return color;
    }

    function calculateHoverColor(color) {
        var darkenFactor = 0.8; // Adjust this value to control the darkness of the hover color
        var r = parseInt(color.substring(1, 3), 16);
        var g = parseInt(color.substring(3, 5), 16);

        var newR = Math.floor(r * darkenFactor).toString(16).padStart(2, "0");
        var newG = Math.floor(g * darkenFactor).toString(16).padStart(2, "0");

        return "#" + newR + newG + "00";
    }


    function applyColors() {
        document.querySelectorAll('#zoom button[data-occupancy]').forEach((button) => {
            const occupancy = parseFloat(button.dataset.occupancy);
            const color = calculateColor(occupancy);
            const hoverColor = calculateHoverColor(color);
            button.style.backgroundColor = color;

            button.addEventListener('mouseenter', () => {
                button.style.backgroundColor = hoverColor;
            });

            button.addEventListener('mouseleave', () => {
                button.style.backgroundColor = color;
            });        });
    }




    // Call the applyColors function when the DOM content is loaded
    document.addEventListener("DOMContentLoaded", applyColors);

</script>
</body>
</html>
  
<script>
    const sidebar = document.querySelector('.sidebar');
    const profileBtn = document.getElementById('profileBtn');
    const homeBtn = document.getElementById('homeBtn');
    const homeIcon = document.getElementById('homeIcon');
    const bookBtn = document.getElementById('bookBtn');
    const starBtn = document.getElementById('starBtn');
    const palBtn = document.getElementById('palBtn');
    const carBtn = document.getElementById('carBtn');
    const refBtn = document.getElementById('refBtn');
    const settingsBtn = document.getElementById('settingsBtn');
    const reportBtn = document.getElementById('reportBtn');
    

    

    var scale = 1,
        panning = false,
        pointX = 0,
        pointY = 0,
        start = { x: 0, y: 0 },
        zoom = document.getElementById("zoom");
    function setTransform() {
        zoom.style.transform = "translate(" + pointX + "px, " + pointY + "px) scale(" + scale + ")";
    }
    zoom.onmousedown = function (e) {
        e.preventDefault();
        start = { x: e.clientX - pointX, y: e.clientY - pointY };
        panning = true;
    }
    zoom.onmouseup = function (e) {
        panning = false;
    }
    zoom.onmousemove = function (e) {
        e.preventDefault();
        if (!panning) {
            return;
        }
        pointX = (e.clientX - start.x);
        pointY = (e.clientY - start.y);
        setTransform();
    }
    zoom.onwheel = function (e) {
        e.preventDefault();
        var xs = (e.clientX - pointX) / scale,
            ys = (e.clientY - pointY) / scale,
            delta = (e.wheelDelta ? e.wheelDelta : -e.deltaY);
        if (scale >= 1 && scale < 3) {
            (delta > 0) ? (scale *= 1.2) : (scale /= 1.2);
        }
        if (scale > 3) {
            scale /= 1.2;
        }
        if (scale <= 1) {
            scale *= 1.2;
        }
        pointX = e.clientX - xs * scale;
        pointY = e.clientY - ys * scale;
        setTransform();
    }

    var byId = function(id) {
        return document.getElementById(id);
    }

    var show = function(id) {
        byId(id).style.display ='block';
    }
    var hide = function(id) {
        byId(id).style.display ='none';
    }

    function checkFavs() {
        let favList = document.getElementById("corec-popup").getAttribute("data-fav");
        favList = favList.substring(1, favList.length-1);
        let favorites = favList;
        if (favList.includes(",")) {
            favorites = favList.split(", ");
        }

        if (favorites.includes("Corec Parking Lot")) {
            document.getElementById("corecStar").src = "${pageContext.request.contextPath}/resources/image/FilledStarIcon.png";
        }
        if (favorites.includes("McCutcheon Drive Parking Garage")) {
            document.getElementById("mccutchStar").src = "${pageContext.request.contextPath}/resources/image/FilledStarIcon.png";
        }
        if (favorites.includes("Ross-Ade Stadium Parking Lot")) {
            document.getElementById("rossadeStar").src = "${pageContext.request.contextPath}/resources/image/FilledStarIcon.png";
        }
        if (favorites.includes("Northwestern St. Parking Garage")) {
            document.getElementById("nwStar").src = "${pageContext.request.contextPath}/resources/image/FilledStarIcon.png";
        }
        if (favorites.includes("University St. Parking Garage")) {
            document.getElementById("univStar").src = "${pageContext.request.contextPath}/resources/image/FilledStarIcon.png";
        }
        if (favorites.includes("Grant St. Parking Garage")) {
            document.getElementById("grantStar").src = "${pageContext.request.contextPath}/resources/image/FilledStarIcon.png";
        }
    }
    function favoriteCorec() {
        if (!document.getElementById("corecStar").src.includes("FilledStarIcon")) {
            document.getElementById("corecStar").src = "${pageContext.request.contextPath}/resources/image/FilledStarIcon.png";

        } else if (document.getElementById("corecStar").src.includes("FilledStarIcon")) {
            document.getElementById("corecStar").src = "${pageContext.request.contextPath}/resources/image/StarIcon.png";
        }
    }
    function favoriteMcCutch() {
        if (!document.getElementById("mccutchStar").src.includes("FilledStarIcon")) {
            document.getElementById("mccutchStar").src = "${pageContext.request.contextPath}/resources/image/FilledStarIcon.png";
        } else if (document.getElementById("mccutchStar").src.includes("FilledStarIcon")) {
            document.getElementById("mccutchStar").src = "${pageContext.request.contextPath}/resources/image/StarIcon.png";
        }
    }
    function favoriteRossAde() {
        if (!document.getElementById("rossadeStar").src.includes("FilledStarIcon")) {
            document.getElementById("rossadeStar").src = "${pageContext.request.contextPath}/resources/image/FilledStarIcon.png";
        } else if (document.getElementById("rossadeStar").src.includes("FilledStarIcon")) {
            document.getElementById("rossadeStar").src = "${pageContext.request.contextPath}/resources/image/StarIcon.png";
        }
    }
    function favoriteNW() {
        if (!document.getElementById("nwStar").src.includes("FilledStarIcon")) {
            document.getElementById("nwStar").src = "${pageContext.request.contextPath}/resources/image/FilledStarIcon.png";
        } else if (document.getElementById("nwStar").src.includes("FilledStarIcon")) {
            document.getElementById("nwStar").src = "${pageContext.request.contextPath}/resources/image/StarIcon.png";
        }
    }
    function favoriteUniv() {
        if (!document.getElementById("univStar").src.includes("FilledStarIcon")) {
            document.getElementById("univStar").src = "${pageContext.request.contextPath}/resources/image/FilledStarIcon.png";
        } else if (document.getElementById("univStar").src.includes("FilledStarIcon")) {
            document.getElementById("univStar").src = "${pageContext.request.contextPath}/resources/image/StarIcon.png";
        }
    }
    function favoriteGrant() {
        if (!document.getElementById("grantStar").src.includes("FilledStarIcon")) {
            document.getElementById("grantStar").src = "${pageContext.request.contextPath}/resources/image/FilledStarIcon.png";
        } else if (document.getElementById("grantStar").src.includes("FilledStarIcon")) {
            document.getElementById("grantStar").src = "${pageContext.request.contextPath}/resources/image/StarIcon.png";
        }
    }
</script>
