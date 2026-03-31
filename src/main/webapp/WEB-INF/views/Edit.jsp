<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
       <%@ page import="in.fmi.entities.Student" %>
    
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Update Student</title>

<style>
    body {
        font-family: Arial;
        background-color: #f2f2f2;
    }

    .container {
        width: 400px;
        margin: 50px auto;
        padding: 20px;
        background: white;
        border-radius: 10px;
        box-shadow: 0 0 10px gray;
    }

    h2 {
        text-align: center;
    }

    input {
        width: 100%;
        padding: 10px;
        margin: 8px 0;
        border-radius: 5px;
        border: 1px solid #ccc;
        margin-bottom: 10px;
    }

    button {
        width: 100%;
        padding: 10px;
        background: green;
        color: white;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        margin-top: 10px;
    }

    button:hover {
        background: darkgreen;
    }
</style>
</head>

<body>

<%
    Student s = (Student) session.getAttribute("user");
%>

<% if (s != null) { %>
    <h3>Welcome <%= s.getName() %></h3>
<% } else { %>
    <h3>User not logged in</h3>
<% } %>

<div class="container">
    <h2>Update Student</h2>
<form action="${pageContext.request.contextPath}/updateStudent" method="post">

    <input type="text" name="rollno" value="${student.rollno}" readonly>

    <input type="text" name="name" value="${student.name}" required>

    <input type="email" name="email" value="${student.email}" required>

    <input type="text" name="address" value="${student.address}" required>

    <button type="submit">Update</button>
</form></div>

</body>
</html>