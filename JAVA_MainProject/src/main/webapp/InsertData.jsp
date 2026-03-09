<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*,java.util.*,java.text.*" isELIgnored="false"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title></title>
</head>
<Style>

@charset "UTF-8";

/* =========================
   BODY
========================= */
body {
    margin: 0;
    padding: 40px 0;
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #43cea2, #185a9d);
}

/* =========================
   GLOBAL TRANSITION
========================= */
.success-box,
button {
    transition: all 0.3s ease-in-out;
}

/* =========================
   FADE IN ANIMATION
========================= */
@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(30px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* =========================
   SUCCESS BOX
========================= */
.success-box {
    background: white;
    padding: 40px;
    border-radius: 10px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    text-align: center;
    width: 400px;
    margin: 50px auto;

    /* Animation */
    animation: fadeIn 0.8s ease-in-out;
}

/* Hover floating effect */
.success-box:hover {
    transform: translateY(-8px);
    box-shadow: 0 18px 40px rgba(0,0,0,0.3);
}

/* =========================
   HEADING
========================= */
h1 {
    color: green;
    margin-bottom: 20px;
}

/* =========================
   BUTTON LINK
========================= */
button {
    display: inline-block;
    margin-top: 20px;
    text-decoration: none;
    background-color: #43cea2;
    color: white;
    padding: 10px 20px;
    border-radius: 5px;
    font-weight: bold;
}

/* Hover animation */
button:hover {
    background-color: #2bb673;
    transform: scale(1.05);
    cursor: pointer;
}

/* =========================
   TABLET SCREEN
========================= */
@media (max-width: 768px) {

    .success-box {
        width: 80%;
        padding: 30px;
    }

    h1 {
        font-size: 22px;
    }

    button {
        padding: 9px 18px;
        font-size: 15px;
    }
}

/* =========================
   MOBILE SCREEN
========================= */
@media (max-width: 480px) {

    body {
        padding: 15px;
    }

    .success-box {
        width: 100%;
        padding: 20px;
        margin: 20px auto;
        border-radius: 8px;
    }

    h1 {
        font-size: 18px;
    }

    button {
        padding: 8px 15px;
        font-size: 14px;
    }
}</Style>
<body>
    
<%String fName=request.getParameter("firstName");
String lName=request.getParameter("lastName");
String ageStr=request.getParameter("age");
String Phone_No=request.getParameter("Phone");

int age=Integer.parseInt(ageStr);


String jDateStr=request.getParameter("joinDate");

java.sql.Date jDate=null;

try
{
	SimpleDateFormat s=new SimpleDateFormat("yyyy-MM-dd'T'hh:mm");
	jDate=new java.sql.Date(s.parse(jDateStr).getTime());
	
}
catch(ParseException pe)
{
	pe.printStackTrace();
}




%>

<sql:setDataSource var="myDB" driver="com.mysql.cj.jdbc.Driver"
         url="jdbc:mysql://localhost:3306/JDBC"
         user="root"  password="Monesh@9123592598"/>
         
 <sql:update dataSource="${myDB}" var="count">
 
 insert into employees(firstName,lastName,age,Phone_No,joinDate) values (?,?,?,?,?)
 
 <sql:param value="<%=fName%>"></sql:param>
 <sql:param value="<%=lName%>"></sql:param>
 <sql:param value="<%=age%>"></sql:param>
 <sql:param value="<%=Phone_No%>"></sql:param>
 <sql:param value="<%=jDate%>"></sql:param>
 
 
 </sql:update>
 
 <!-- <sql:query dataSource="${myDB}" var="result">
    SELECT * FROM employees
</sql:query> -->




<div class="success-box">
    <h1>${count} Record Inserted Successfully 🎉</h1>
    <button onclick="history.back()">Go Back To Form</button>
</div>
 
 

 <!--   <table border="1" cellpadding="10" class="table" >
    <tr>
        <th>ID</th>
        <th>First Name</th>
        <th>Last Name</th>
        <th>Age</th>
        <th>Phone_NO</th>
        <th>Join Date</th>
    </tr>

    <c:forEach var="row" items="${result.rows}">
        <tr>
            <td>${row.emp_id}</td>
            <td>${row.firstname}</td>
            <td>${row.lastname}</td>
            <td>${row.age}</td>
            <td>${row.Phone_No}</td>
            <td>${row.joindate}</td>
        </tr>
    </c:forEach>
</table> -->
 



</body>
</html>