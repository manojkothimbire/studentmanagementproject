<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Forgot Password</h2>

<form action="forgot-password" method="post">
    Enter Email:
    <input type="email" name="email" required>

    <button type="submit">Next</button>
</form>

<p style="color:red">${error}</p>
</body>
</html>