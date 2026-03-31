<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Management System</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family: 'Poppins', sans-serif;
}

body{
    background: linear-gradient(135deg, #667eea, #764ba2);
    color:white;
}

/* Navbar */
.navbar{
    display:flex;
    justify-content:space-between;
    padding:15px 50px;
    background: rgba(0,0,0,0.2);
}

.navbar h2{
    font-weight:600;
}

.navbar a{
    color:white;
    text-decoration:none;
    margin-left:20px;
    font-weight:500;
}

.navbar a:hover{
    text-decoration:underline;
}

/* Hero Section */
.hero{
    display:flex;
    align-items:center;
    justify-content:space-around;
    padding:50px;
}

.hero-text{
    max-width:500px;
}

.hero h1{
    font-size:40px;
    margin-bottom:20px;
}

.hero p{
    margin-bottom:20px;
}

.btn{
    padding:12px 20px;
    margin-right:10px;
    border:none;
    border-radius:8px;
    cursor:pointer;
    font-size:16px;
}

.btn-register{
    background:#4CAF50;
    color:white;
}

.btn-login{
    background:#fff;
    color:#333;
}

/* Image */
.hero img{
    width:350px;
}

/* Footer */
.footer{
    text-align:center;
    padding:15px;
    background: rgba(0,0,0,0.2);
    margin-top:30px;
}
</style>
</head>

<body>

<!-- Navbar -->
<div class="navbar">
    <h2>🎓 SMS</h2>
    <div>
        <a href="home">Home</a>
        <a href="${pageContext.request.contextPath}/register">Register</a>
     <a href="${pageContext.request.contextPath}/login">Login</a>
    </div>
</div>

<!-- Hero Section -->
<div class="hero">

    <div class="hero-text">
        <h1>Student Management System</h1>
        <p>Manage student records, courses, and login system easily with a simple dashboard.</p>

        <a href="register">
            <button class="btn btn-register">Register</button>
        </a>

        <a href="login">
            <button class="btn btn-login">Login</button>
        </a>
    </div>

    <!-- Sample Image -->
    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135755.png">

</div>

<!-- Footer -->
<div class="footer">
    <p>© 2026 Student Management System</p>
</div>

</body>
</html>