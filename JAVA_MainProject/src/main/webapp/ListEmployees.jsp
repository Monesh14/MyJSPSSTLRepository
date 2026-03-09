<%@ page contentType="text/html;charset=UTF-8" import="sl314.myclasses.Data,java.sql.*" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<!DOCTYPE html>
<html>
<head>
<title>Employee List</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
/* ===============================
   BODY BACKGROUND
=================================*/
body {
    margin: 0;
    padding: 40px 0;
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #667eea, #764ba2);
    display: flex;
    flex-direction: column;
    align-items: center;
}


/* ===============================
   HEADING STYLE
=================================*/
h1 {
    color: white;
    margin-bottom: 25px;
    animation: fadeInDown 0.8s ease-in-out;
}


/* ===============================
   TABLE CONTAINER STYLE
=================================*/
table {
    width: 85%;
    max-width: 1000px;
    background: white;
    border-collapse: collapse;
    border-radius: 15px;
    overflow: hidden;
    box-shadow: 0 15px 35px rgba(0,0,0,0.3);
    animation: fadeInUp 0.8s ease-in-out;
}


/* Table Header */
th {
    background-color: black;
    color: white;
    padding: 12px;
    font-size: 16px;
}


/* Table Data */
td {
    padding: 10px;
    text-align: center;
    border-bottom: 1px solid #ddd;
}


/* Zebra Striping */
tr:nth-child(even) {
    background-color: #f2f2f2;
}


/* Hover Effect */
tr:hover {
    background-color: #e6e6ff;
    transition: 0.3s;
}


/* ===============================
   BACK BUTTON
=================================*/
#back {
    margin-top: 30px;
}

#back button {
    padding: 12px 25px;
    border: none;
    border-radius: 8px;
    background: black;
    color: white;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

#back button:hover {
    background: #667eea;
}


/* ===============================
   ANIMATIONS
=================================*/
@keyframes fadeInDown {
    from {
        opacity: 0;
        transform: translateY(-40px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(40px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}


/* ===============================
   RESPONSIVE DESIGN
=================================*/

/* Tablet */
@media (max-width: 768px) {

    table {
        width: 95%;
        font-size: 14px;
    }

    th, td {
        padding: 8px;
    }

    h1 {
        font-size: 20px;
        text-align: center;
    }
}


/* Mobile */
@media (max-width: 480px) {

    table {
        width: 100%;
        font-size: 12px;
    }

    th, td {
        padding: 6px;
    }

    h1 {
        font-size: 16px;
    }

    #back button {
        width: 100%;
    }
}
</style>

</head>
<body>



<!-- Database Connection -->
<!-- <sql:setDataSource var="myDB"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/JDBC"
    user="root"
    password="Monesh@9123592598"/>


<sql:query dataSource="${myDB}" var="result">
    SELECT * FROM employees
</sql:query>

<div class="table-container">
<table>
    <tr>
        <th>ID</th>
        <th>First Name</th>
        <th>Last Name</th>
        <th>Age</th>
        <th>Phone_No</th>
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

</table>
</div>

<Center>
<button onclick="history.back()">Go Back</button>
</Center> -->


<H1>The following are the list of employees:</H1>
<%Data d=(Data)application.getAttribute("data");
ResultSet rs=d.rs;%>
<table>  
<tr>
<th>ID</th>
<th>FirstName</th>
<th>LastName</th>
<th>Phone_No</th>
<th>Age</th>
<th>Join Date</th>
</tr>
<tr>
<%
while(rs.next())
{
%>
<tr>
<td><%=rs.getInt(1)%></td>
<td><%=rs.getString(2)%></td>
<td><%=rs.getString(3)%></td>
<td><%=rs.getString(4)%></td>
<td><%=rs.getInt(5)%></td>
<td><%=rs.getDate(6)%></td>
</tr>
<%}%>
</table>

<div id="back"><button onclick="history.back();">Go back</button></div>


</body>
</html>