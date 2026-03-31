<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="in.fmi.entities.Student" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Dashboard</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: #f4f6f9;
    }

    /* Navbar */
    .navbar {
        background: #2c3e50;
        color: white;
        padding: 15px 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .navbar h2 {
        margin: 0;
    }

    .logout-btn {
        background: #e74c3c;
        color: white;
        padding: 8px 15px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
    }

    /* Container */
    .container {
        padding: 30px;
    }

    .welcome {
        margin-bottom: 20px;
    }

    /* Course Cards */
    .courses {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 20px;
    }

    .card {
        background: white;
        border-radius: 10px;
        padding: 20px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        transition: 0.3s;
    }

    .card:hover {
        transform: translateY(-5px);
    }

    .card h3 {
        margin-top: 0;
        color: #2c3e50;
    }

    .card p {
        color: #555;
    }

    .btn {
        display: inline-block;
        margin-top: 10px;
        padding: 8px 12px;
        background: #3498db;
        color: white;
        text-decoration: none;
        border-radius: 5px;
    }

</style>
</head>

<body>

<%
    Student s = (Student) session.getAttribute("user");
%>

<!-- Navbar -->
<div class="navbar">
    <h2>Student Dashboard</h2>

  <form action="logout" method="get">
    <button class="logout-btn">Logout</button>
</form>
</div>

<div class="container">

    <!-- Welcome -->
    <div class="welcome">
        <% if (s != null) { %>
            <h2>Welcome, <%= s.getName() %> 👋</h2>
        <% } else { %>
            <h2>User not logged in</h2>
        <% } %>
    </div>

    <!-- Courses -->
    <h2>📚 Available Courses</h2>

    <div class="courses">

        <div class="card">
            <h3>Java Programming</h3>
            <p>Learn core Java, OOP concepts, and real-world applications.</p>
            <a href="#" class="btn">View Course</a>
        </div>

        <div class="card">
            <h3>Spring Boot</h3>
            <p>Build REST APIs and web apps using Spring Boot.</p>
            <a href="#" class="btn">View Course</a>
        </div>

        <div class="card">
            <h3>MySQL Database</h3>
            <p>Master database design, queries, and relationships.</p>
            <a href="#" class="btn">View Course</a>
        </div>

        <div class="card">
            <h3>Frontend (HTML, CSS, JS)</h3>
            <p>Design beautiful UI and interactive websites.</p>
            <a href="#" class="btn">View Course</a>
        </div>

    </div>

</div>

</body>
</html>