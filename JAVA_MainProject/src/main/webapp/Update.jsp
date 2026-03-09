<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.text.ParseException" %>
<%@ page import="java.util.Date" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Welecome</title>
<style>
/* ===== RESET ===== */
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family: Arial, Helvetica, sans-serif;
}

/* ===== BODY ===== */
body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#43cea2,#185a9d);
}

/* ===== OUTPUT BOX ===== */
#output{
    width:60%;
    background:white;
    padding:40px;
    border-radius:15px;
    text-align:center;
    box-shadow:0 15px 35px rgba(0,0,0,0.3);
    animation:fadeInScale 0.7s ease forwards;
}

/* ===== SUCCESS ICON EFFECT ===== */
#output h1{
    color:#2bb673;
    margin-bottom:15px;
    animation:slideDown 0.6s ease;
}

/* ===== ROW COUNT TEXT ===== */
#output p{
    margin-bottom:20px;
    font-size:16px;
    color:#333;
}

/* ===== BUTTON ===== */
button{
    padding:10px 20px;
    border:none;
    border-radius:8px;
    background:linear-gradient(135deg,#43cea2,#2bb673);
    color:white;
    font-size:15px;
    cursor:pointer;
    transition:all 0.3s ease;
}

/* Hover Animation */
button:hover{
    transform:translateY(-4px);
    box-shadow:0 10px 20px rgba(0,0,0,0.3);
}

/* Click Effect */
button:active{
    transform:scale(0.95);
}

/* ===== ANIMATIONS ===== */

@keyframes fadeInScale{
    from{
        opacity:0;
        transform:scale(0.8);
    }
    to{
        opacity:1;
        transform:scale(1);
    }
}

@keyframes slideDown{
    from{
        transform:translateY(-20px);
        opacity:0;
    }
    to{
        transform:translateY(0);
        opacity:1;
    }
}

/* ================= MEDIA QUERY ================= */

/* ===== Tablet ===== */
@media (max-width: 992px){
    #output{
        width:80%;
        padding:30px;
    }
}

/* ===== Mobile ===== */
@media (max-width: 600px){

    body{
        padding:20px;
    }

    #output{
        width:100%;
        padding:25px;
        border-radius:12px;
    }

    #output h1{
        font-size:18px;
    }

    #output p{
        font-size:14px;
    }

    button{
        width:100%;
        font-size:14px;
    }
}

</style>
</head>
<body>

<%
int myKey = Integer.parseInt(request.getParameter("myId"));
String[] myFieldArray = request.getParameterValues("myField");

if(myFieldArray == null){
%>
    <div id="output">
        <h2>No fields selected!</h2>
        <button onclick="history.back()">Go Back</button>
    </div>
<%
    return;
}

String myUpdateQuery = "UPDATE employees SET ";

for(int i=0; i<myFieldArray.length; i++) {
    if(i < myFieldArray.length - 1) {
        myUpdateQuery += myFieldArray[i] + "=?, ";
    } else {
        myUpdateQuery += myFieldArray[i] + "=? WHERE Emp_id=?";
    }
}
%>

<c:set var="myQuery" value="<%=myUpdateQuery%>" />
<c:set var="myKeyValue" value="<%=myKey%>" />

<sql:setDataSource 
    var="myDB"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/JDBC"
    user="root"
    password="Monesh@9123592598"/>

<sql:update dataSource="${myDB}" var="count">
    ${myQuery}

<%
for(int k=0; k<myFieldArray.length; k++) {

    String fieldName = myFieldArray[k] + "Input";

    if(myFieldArray[k].equals("Age")) {

        int ageValue = Integer.parseInt(request.getParameter(fieldName));
%>
        <sql:param value="<%=ageValue%>" />
<%
    }
    else if(myFieldArray[k].equals("Joindate")) {

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
        Date joinDate = null;

        try {
            joinDate = sdf.parse(request.getParameter(fieldName));
        } catch(ParseException pe) {
            pe.printStackTrace();
        }
%>
        <sql:param value="<%=joinDate%>" />
<%
    }
    else {
        String myValue = request.getParameter(fieldName);
%>
        <sql:param value="<%=myValue%>" />
<%
    }
}
%>

    <sql:param value="${myKeyValue}" />
</sql:update>

<div id="output">
    <h1>Record Updated Successfully</h1>
    <p>Rows Affected: ${count}</p>
    <button onclick="history.back()">Go Back</button>
   
</div>

</body>
</html>