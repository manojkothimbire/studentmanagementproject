<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Student</title>

<style>
    body {
        font-family: Arial;
        background-color: #f2f2f2;
    }

    .container {
        width: 400px;
        margin: 100px auto;
        padding: 20px;
        background: white;
        border-radius: 10px;
        box-shadow: 0 0 10px gray;
        text-align: center;
    }

    h2 {
        color: red;
    }

    button {
        padding: 10px 20px;
        margin: 10px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
    }

    .delete-btn {
        background-color: red;
        color: white;
    }

    .cancel-btn {
        background-color: gray;
        color: white;
    }

    button:hover {
        opacity: 0.8;
    }
</style>
</head>

<body>

<div class="container">
    <h2>Are you sure you want to delete?</h2>

    <p>Roll No: ${student.rollno}</p>
    <p>Name: ${student.name}</p>

    <!-- ✅ Confirm Delete -->
  <form action="${pageContext.request.contextPath}/delete/${student.rollno}" method="get">
    <button type="submit">Yes, Delete</button>
</form>
    <!-- ❌ Cancel -->
    <a href="${pageContext.request.contextPath}/login">
        <button class="cancel-btn">Cancel</button>
    </a>
</div>

</body>
</html>