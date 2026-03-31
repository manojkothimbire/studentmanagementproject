<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css"/>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins', sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#667eea,#764ba2);
}

.container{
    width:380px;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    margin-bottom:20px;
}

.input-group{
    margin-bottom:15px;
}

.input-group input{
    width:100%;
    padding:10px;
    border-radius:8px;
    border:1px solid #ccc;
    outline:none;
}

.input-group input:focus{
    border-color:#667eea;
}

.btn{
    width:100%;
    padding:12px;
    border:none;
    border-radius:8px;
    background:linear-gradient(135deg,#667eea,#764ba2);
    color:white;
    font-size:16px;
    cursor:pointer;
    margin-top:10px;
}

.btn:hover{
    opacity:0.9;
}

/* Social buttons */
.social{
    margin-top:20px;
    display:flex;
    gap:10px;
}

.social a{
    flex:1;
    text-align:center;
    padding:10px;
    border-radius:8px;
    color:white;
    text-decoration:none;
}

.facebook{
    background:#4267B2;
}

.google{
    background:#db4437;
}

.signup{
    text-align:center;
    margin-top:15px;
}
.signup a{
    color:#667eea;
    text-decoration:none;
}
</style>

</head>

<body>

<div class="container">

    <h2>🔐 Login</h2>

    <form action="login" method="post">
        <div class="input-group">
            <input type="text" name="email" placeholder="Email" required>
        </div>

        <div class="input-group">
            <input type="password" name="password" placeholder="Password" required>
        </div>

        <button class="btn">Login</button>
    </form>

   

    <div class="signup">
        Not a member? 
        <a href="${pageContext.request.contextPath}/register">Register</a>
    </div>
    <div class="signup">
          <a href="/forgot">Forgot Password?</a>
</div>

</body>
</html>