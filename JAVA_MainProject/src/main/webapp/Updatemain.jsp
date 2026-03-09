<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employees Management</title>
 <link rel="stylesheet" href="Index.css"> 
</head>

<body>

<!-- ================= INSERT FORM ================= -->

<div class="form-container">
    <h2>Employee Registration</h2>

    <form action="InsertData.jsp" method="POST">
        <fieldset>

            <div class="form-group">
                <label>FirstName:</label>
                <input type="text" name="firstName" required>
            </div>

            <div class="form-group">
                <label>LastName:</label>
                <input type="text" name="lastName" required>
            </div>

            <div class="form-group">
                <label>Age:</label>
                <input type="number" name="age" required>
            </div>

            <div class="form-group">
                <label>Phone_No:</label>
                <input type="text" name="Phone" required>
            </div>

            <div class="form-group">
                <label>Date:</label>
                <input type="datetime-local" name="joinDate" required>
            </div>

            <input type="submit" value="Submit" class="button">

        </fieldset>
    </form>
</div>

<!-- ================= UPDATE SECTION ================= -->

<div class="update-container">

    <div id="updateHeading">
        <h1>Update Record Form:</h1>
    </div>

    <!-- DATABASE CONNECTION -->
    <sql:setDataSource 
        var="myDB"
        driver="com.mysql.cj.jdbc.Driver"
        url="jdbc:mysql://localhost:3306/JDBC"
        user="root"
        password="Monesh@9123592598"/>

    <!-- FETCH IDS -->
    <sql:query dataSource="${myDB}" var="ids">
        SELECT Emp_id FROM employees
    </sql:query>

    <div id="inputs">

        <form action="Update.jsp" method="POST">

            <!-- ID Dropdown -->
            <div class="input-row inpur-row1">
                <span class="id-label">Please select the ID to update           	:</span>
                <select name="myId" required>
                    <c:forEach var="row" items="${ids.rows}">
                        <option value="${row.Emp_id}">
                            ${row.Emp_id}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <!-- First Name -->
            <div class="input-row">
                <input type="checkbox" name="myField" value="FirstName">
                <span>FirstName</span>
                
                 <span class="value-label">Value:</span>
                <input type="text" name="FirstNameInput">
            </div>

            <!-- Last Name -->
            <div class="input-row">
                <input type="checkbox" name="myField" value="LastName">
                <span>LastName</span>
                
                 <span class="value-label">Value:</span>
                <input type="text" name="LastNameInput">
            </div>

            <!-- Phone -->
            <div class="input-row">
                <input type="checkbox" name="myField" value="Phone_No">
                <span>Phone_Number</span>
                
                 <span class="value-label">Value:</span>
                <input type="text" name="Phone_NoInput">
            </div>

            <!-- Age -->
            <div class="input-row">
                <input type="checkbox" name="myField" value="Age">
                <span>Age</span>
                
                 <span class="value-label">Value:</span>
                <input type="text" name="AgeInput">
            </div>

            <!-- Join Date -->
            <div class="input-row">
                <input type="checkbox" name="myField" value="Joindate">
                <span>Join_Date</span>
                
                 <span class="value-label">Value:</span>
                <input type="datetime-local" name="JoindateInput">
            </div>

            <br>
            <input type="submit" value="Update" class="button">

        </form>
    </div>
</div>


<div id="listEmployees">
<form action="ListEmployees.jsp" method="POST">
<H1>Please click the below button to get all employees:</H1>
<input  type="submit" value="submit">
</form>
</div>




<div id="deleteHeading"><H1>Delete Record Form:</H1></div>
<div id="deleteEmployees">
<div id="deleteLabels">
<ul>
<li><label>Id:</label></li>
</ul>
</div>
<div id="deleteForm">
<form action="DeleteEmployees.jsp" method="POST">
<select name="myDeleteId" style="margin-top:0px;">

<c:forEach var="myId" items="${ids.rows}">
<option value="${myId.Emp_id}">${myId.Emp_id}</option>
</c:forEach>
</select>
<br>
<input type="submit" value="submit">

</form>
</div>

</div>


    

</body>
</html>