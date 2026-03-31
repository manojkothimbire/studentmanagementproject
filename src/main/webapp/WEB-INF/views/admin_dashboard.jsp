<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="in.fmi.entities.Student" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"/>

<style>
body {
  margin: 0;
  font-family: 'Poppins', sans-serif;
  background: #f4f6f9;
}

/* Sidebar */
.sidebar {
  width: 220px;
  height: 100vh;
  background: #2c3e50;
  position: fixed;
  color: white;
  padding-top: 20px;
}

.sidebar h2 {
  text-align: center;
  margin-bottom: 30px;
}

.sidebar a {
  display: block;
  color: white;
  padding: 12px 20px;
  text-decoration: none;
}

.sidebar a:hover {
  background: #34495e;
}

/* Main */
.main {
  margin-left: 220px;
  padding: 20px;
}

/* Topbar */
.topbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background: white;
  padding: 15px;
  border-radius: 10px;
  box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

/* Table */
.table-container {
  margin-top: 20px;
  background: white;
  padding: 20px;
  border-radius: 10px;
  box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

table {
  width: 100%;
  border-collapse: collapse;
}

table thead {
  background: #3498db;
  color: white;
}

table th, table td {
  padding: 12px;
  text-align: center;
}

table tbody tr:nth-child(even) {
  background: #f2f2f2;
}

/* Buttons */
.btn {
  padding: 6px 12px;
  border-radius: 5px;
  text-decoration: none;
  color: white;
}

.edit {
  background: #27ae60;
}

.delete {
  background: #e74c3c;
}

.logout {
  background: #e74c3c;
  padding: 8px 15px;
  border-radius: 5px;
  color: white;
  text-decoration: none;
}
</style>

</head>

<body>

<%
    Student s = (Student) session.getAttribute("user");
%>

<!-- Sidebar -->
<div class="sidebar">
  <h2>Admin Panel</h2>
  <a href="#"><i class="fas fa-users"></i> Students</a>
  <a href="#"><i class="fas fa-book"></i> Courses</a>
  <a href="#"><i class="fas fa-chart-line"></i> Reports</a>
</div>

<!-- Main Content -->
<div class="main">

  <!-- Topbar -->
  <div class="topbar">
    <div>
      <% if (s != null) { %>
        <h3>Welcome, <%= s.getName() %> 👋</h3>
      <% } else { %>
        <h3>Admin Dashboard</h3>
      <% } %>
    </div>

    <div>
      <a href="${pageContext.request.contextPath}/logout" class="logout">Logout</a>
    </div>
  </div>

  <!-- Table -->
  <div class="table-container">
    <h2>Student List</h2>

    <table>
      <thead>
        <tr>
          <th>Roll No</th>
          <th>Name</th>
          <th>Email</th>
          <th>Address</th>
          <th>Edit</th>
          <th>Delete</th>
        </tr>
      </thead>

      <tbody>
        <c:forEach var="student" items="${students}">
          <tr>
            <td>${student.rollno}</td>
            <td>${student.name}</td>
            <td>${student.email}</td>
            <td>${student.address}</td>

            <td>
              <a href="${pageContext.request.contextPath}/Edit/${student.rollno}" class="btn edit">
                Edit
              </a>
            </td>

            <td>
              <a href="${pageContext.request.contextPath}/delete/${student.rollno}"
                 onclick="return confirm('Are you sure?')" 
                 class="btn delete">
                Delete
              </a>
            </td>

          </tr>
        </c:forEach>
      </tbody>

    </table>
  </div>

</div>

</body>
</html>