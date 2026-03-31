<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>Reset Password</h2>

<form action="reset-password" method="post">
    
    <input type="hidden" name="email" value="${email}">

    New Password:
    <input type="password" name="password" required>

    <button type="submit">Update Password</button>
</form>
</body>
</html>