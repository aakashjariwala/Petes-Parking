<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="legacy-page">
<c:if test="${not empty errors}">
<div class="alert alert-danger">
    <ul class="list-unstyled">
        <c:forEach items="${errors}" var="error">
            <li>${error}</li>
        </c:forEach>
    </ul>
</div>
</c:if>
<div id="container">
    <h1 id="header-line">Edit - Points </h1>
    <div id="buttons">

        <form method="POST" id="managePointForm">

            <button class="circle-btn" id="add-btn" disabled>+</button>
        <button class="circle-btn" id="deduct-btn" disabled>-</button>
        </form>
    </div>
    <div id="points">
        <h2>Custom points to be changed:</h2>
        <form action="${pageContext.request.contextPath}/admin/updatePoint" method="post" id="points-to-add">
            <label for="points-input">Points</label>
            <input type="number" id="points-input" name="points" required>
            <input class="input-button" type="submit" value="Add" disabled>
            <input class="input-button" type="submit" value="Deduct" disabled>
        </form>
    </div>
    <div id="points-to-change">
        <h2>Edit points in increments:</h2>
        <label for="number-select">Points:</label>
        <select class="dropdown" id="number-select">
            <option value="5">5</option>
            <option value="10">10</option>
            <option value="15">15</option>
            <option value="20">20</option>
            <option value="25">25</option>
            <option value="30">30</option>
            <option value="35">35</option>
            <option value="40">40</option>
            <option value="45">45</option>
            <option value="50">50</option>
        </select>
        <button class="input-button" id="save-btn" value="add" disabled>Add</button>
        <%-- button next to custom points in increments of 5--%>

        <button class="input-button" id="save-btn2" value="minus" disabled>Deduct</button>
        <%-- deduct button next to custom points in increments of 5--%>

    </div>
    <div class="row">
        <div class="col-md-12">
            <h3>Users List:</h3>
            <form action="" method="POST" id="userForm">
                <input type="hidden" name="selectedUserId" id="selectedUserId">
                <table class="table table-striped">
                    <thead>
                    <tr>
                        <th>User ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Points</th>
                        <th>User Role</th>
                    </tr>
                    </thead>
                    <tbody>
                    <!-- Loop through the users and display the list -->
                    <c:forEach items="${adminUserList}" var="user" varStatus="status">
                        <tr class="user-row" data-user-id="${user.id}" data-points="${user.points}" data-name="${user.firstName} ${user.lastName}">
                            <td>${user.id}</td>
                            <td>${user.firstName} ${user.lastName}</td>
                            <td>${user.email}</td>
                            <td>${user.points}</td>
                            <td>${user.userRole}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </form>
            <a href="${pageContext.request.contextPath}/adminview">
                <button type="button" class="btn btn-primary">Back</button>
            </a>
        </div>
    </div>
</div>

<script>
    // Add click event listeners for user rows
    document.querySelectorAll('.user-row').forEach(row => {
        row.addEventListener('click', function() {
            document.querySelectorAll('.user-row').forEach(el => el.classList.remove('selected'));

            let deduct = document.getElementById('deduct-btn');
            let add = document.getElementById('add-btn');
            let save1 = document.getElementById('save-btn');
            let save2 = document.getElementById('save-btn2');


            this.classList.add('selected');
            let userId = this.dataset.userId;
            let points = this.dataset.points;
            let userName = this.dataset.name;

            add.disabled = false;
            document.querySelectorAll('#points-to-add input[type="submit"]').forEach(btn => { btn.disabled = false;});

            save1.disabled = false;
            save2.disabled = false;
            deduct.disabled = points === '0';

            document.getElementById('selectedUserId').value = userId;
            console.log("Clicked User ID:", userId);


            document.getElementById('header-line').innerHTML = `Edit ` + userName +   `'s points`;

        });
    });

    document.getElementById('add-btn').addEventListener('click', function() {
        let points = 1;
        let userId = document.getElementById('selectedUserId').value;
        if (userId) {
            console.log("Clicked User ID2:", userId);

            let managePointForm = document.getElementById('managePointForm');
            managePointForm.action = `${pageContext.request.contextPath}/admin/updatePoint`;
            let userIdInput = document.createElement('input');
            userIdInput.type = 'hidden';
            userIdInput.name = 'userId';
            userIdInput.value = userId;
            managePointForm.appendChild(userIdInput);

            let actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'type';
            actionInput.value = "ADD";
            managePointForm.appendChild(actionInput);

            let amountInput = document.createElement('input');
            amountInput.type = 'hidden';
            amountInput.name = 'amount';
            amountInput.value = 1;
            managePointForm.appendChild(amountInput);

            managePointForm.submit();
        }
    });

    document.getElementById('deduct-btn').addEventListener('click', function() {
        let points = 1;
        let userId = document.getElementById('selectedUserId').value;
        if (userId) {
            let managePointForm = document.getElementById('managePointForm');
            managePointForm.action = `${pageContext.request.contextPath}/admin/updatePoint`;
            let userIdInput = document.createElement('input');
            userIdInput.type = 'hidden';
            userIdInput.name = 'userId';
            userIdInput.value = userId;
            managePointForm.appendChild(userIdInput);

            let actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'type';
            actionInput.value = "MINUS";
            managePointForm.appendChild(actionInput);

            let amountInput = document.createElement('input');
            amountInput.type = 'hidden';
            amountInput.name = 'amount';
            amountInput.value = 1;
            managePointForm.appendChild(amountInput);

            managePointForm.submit();        }
    });

    document.querySelectorAll('#points-to-add input[type="submit"]').forEach(btn => {
        btn.addEventListener('click', function(event) {
            event.preventDefault();
            let points = document.getElementById('points-input').value;
            let userId = document.getElementById('selectedUserId').value;
            let action = this.value.toLowerCase();


            if (userId && points) {
                console.log("Information: ", userId, points, action);

                let managePointForm = document.getElementById('managePointForm');
                managePointForm.action = `${pageContext.request.contextPath}/admin/updatePoint`;
                let userIdInput = document.createElement('input');
                userIdInput.type = 'hidden';
                userIdInput.name = 'userId';
                userIdInput.value = userId;
                managePointForm.appendChild(userIdInput);

                let actionInput = document.createElement('input');
                actionInput.type = 'hidden';
                actionInput.name = 'type';
                actionInput.value = action;
                managePointForm.appendChild(actionInput);

                let amountInput = document.createElement('input');
                amountInput.type = 'hidden';
                amountInput.name = 'amount';
                amountInput.value = points;
                managePointForm.appendChild(amountInput);

                managePointForm.submit();               }
        });
    });

    document.getElementById('save-btn').addEventListener('click', function() {
        let points = document.getElementById('number-select').value;
        let userId = document.getElementById('selectedUserId').value;
        let action = this.value.toLowerCase();

        if (userId && points) {
            let managePointForm = document.getElementById('managePointForm');
            managePointForm.action = `${pageContext.request.contextPath}/admin/updatePoint`;
            let userIdInput = document.createElement('input');
            userIdInput.type = 'hidden';
            userIdInput.name = 'userId';
            userIdInput.value = userId;
            managePointForm.appendChild(userIdInput);

            let actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'type';
            actionInput.value = action;
            managePointForm.appendChild(actionInput);

            let amountInput = document.createElement('input');
            amountInput.type = 'hidden';
            amountInput.name = 'amount';
            amountInput.value = points;
            managePointForm.appendChild(amountInput);

            managePointForm.submit();            }
    });

    document.getElementById('save-btn2').addEventListener('click', function() {
        let points = document.getElementById('number-select').value;
        let userId = document.getElementById('selectedUserId').value;
        let action = this.value.toLowerCase();

        if (userId && points) {
            let managePointForm = document.getElementById('managePointForm');
            managePointForm.action = `${pageContext.request.contextPath}/admin/updatePoint`;
            let userIdInput = document.createElement('input');
            userIdInput.type = 'hidden';
            userIdInput.name = 'userId';
            userIdInput.value = userId;
            managePointForm.appendChild(userIdInput);

            let actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'type';
            actionInput.value = action;
            managePointForm.appendChild(actionInput);

            let amountInput = document.createElement('input');
            amountInput.type = 'hidden';
            amountInput.name = 'amount';
            amountInput.value = points;
            managePointForm.appendChild(amountInput);

            managePointForm.submit();            }
    });


    function updatePoints(userId, points, action) {
        const url = `${pageContext.request.contextPath}/admin/updatePoints`;
        fetch(url, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({userId: userId, points: points, action: action})
        })
            .then(response => response.json())
            .then(() => location.reload())
            .catch(error => console.error('Error:', error));
    }
</script>
</div>
