<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.text.*" isELIgnored="false"%>
    <%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql"%> 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DELETE WELCOME</title>

<Style>

/* ===============================
   BODY BACKGROUND
=================================*/
body {
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
    min-height: 100vh;
    background: linear-gradient(to right, #667eea, #764ba2);

    display: flex;
    justify-content: center;
    align-items: center;
}


/* ===============================
   DELETE WELCOME CARD
=================================*/
#deleteWelcome {
    width: 500px;
    max-width: 90%;
    background: #ffffff;
    padding: 50px;
    border-radius: 20px;
    text-align: center;
    box-shadow: 0 15px 40px rgba(0,0,0,0.3);

    animation: fadeSlide 0.8s ease-in-out;
}


/* ===============================
   HEADING STYLE
=================================*/
#deleteWelcome h1 {
    color: #c0392b;   /* Red for delete */
    font-size: 28px;
    margin-bottom: 20px;
}


/* ===============================
   PARAGRAPH STYLE
=================================*/
#deleteWelcome p {
    font-size: 18px;
    color: #555;
    margin-bottom: 30px;
}


/* ===============================
   BACK BUTTON
=================================*/
#deleteWelcome a {
    display: inline-block;
    padding: 12px 25px;
    background: black;
    color: white;
    text-decoration: none;
    border-radius: 8px;
    font-weight: bold;
    transition: 0.3s;
}

#deleteWelcome a:hover {
    background: #667eea;
}


/* ===============================
   ANIMATION
=================================*/
@keyframes fadeSlide {
    from {
        opacity: 0;
        transform: translateY(-40px);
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

    #deleteWelcome {
        width: 80%;
        padding: 35px;
    }

    #deleteWelcome h1 {
        font-size: 22px;
    }

    #deleteWelcome p {
        font-size: 16px;
    }
}

/* Mobile */
@media (max-width: 480px) {

    #deleteWelcome {
        width: 95%;
        padding: 25px;
        border-radius: 15px;
    }

    #deleteWelcome h1 {
        font-size: 18px;
    }

    #deleteWelcome p {
        font-size: 14px;
    }

    #deleteWelcome a {
        width: 100%;
    }
}

</Style>

</head>
<body>

<%
int id=Integer.parseInt(request.getParameter("myDeleteId"));

%>
<sql:setDataSource var="myDB" driver="com.mysql.cj.jdbc.Driver" url="jdbc:mysql://localhost:3306/JDBC" user="root" password="Monesh@9123592598"/>
<sql:update dataSource="${myDB}" var="count">
delete from employees where Emp_id=?
<sql:param value="<%=id%>"></sql:param>
</sql:update>

<!--  <div id="output">
<H1>Record deleted Successfully</H1>
<button onclick="history.back()">Go Back</button>
</div> -->

<div id="deleteWelcome">
    <h1>Record Deleted Successfully!</h1>
    <p>The selected employee record has been removed.</p>
    <a href="Updatemain.jsp">Go Back</a>
</div>

</body>
</html>