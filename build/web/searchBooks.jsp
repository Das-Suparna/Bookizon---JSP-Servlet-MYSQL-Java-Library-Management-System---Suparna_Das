<%-- 
    Document   : searchBooks
    Created on : 27 Aug, 2024, 7:15:18 PM
    Author     : soma
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="javax.servlet.http.*, javax.servlet.*"%>
<%
    // Get the session
    String username = null;

    // Check if a session exists and retrieve the username
    if (session != null) {
        username = (String) session.getAttribute("username");
    }

    // Redirect to login page if username is not found (user is not logged in)
    if (username == null) {
        response.sendRedirect("index.html");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Books</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
</head>
<body>
     <nav class="navbar navbar-expand-lg" style="background-color: #28324e;color: #ffffff;">
            <div class="container-fluid">
                <span class="navbar-brand mb-0 h1">
                    <h2 class="text-white">
                        <a href="dashboard.jsp" class="text-white">BOOKIZON</a>
                    </h2>
                </span>
                <div class="d-flex">
                    <span class="navbar-text me-3 text-white">Welcome: <%= username %></span>
                    <a href="logout.jsp" class="btn btn-danger">Log Out</a>
                </div>
            </div>
        </nav>
      <nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container-fluid">
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav mx-auto">
                <li class="nav-item mx-5">
                    <a class="nav-link text-black" href="dashboard.jsp"><b>ANALYTICS</b></a>
                </li>
                <li class="nav-item mx-5">
                    <a class="nav-link text-black" href="dashboardmember.jsp"><b>MEMBERS</b></a>
                </li>
                <li class="nav-item mx-5  ">
                    <a class="nav-link text-white " style="background-color: darkorange;border-radius: 10px;"   href="dashboardbook.jsp"><b>BOOKS</b></a>
                </li>
            </ul>
        </div>
    </div>
</nav>               
                    
    <div class="container">
        <h2 class="mt-5">Search Books</h2>
        <form action="SearchBooksServlets" method="get">
            <div class="mb-3">
                <label for="search" class="form-label">Search by Book Name</label>
                <input type="text" class="form-control" id="search" name="search" required>
            </div>
            <button type="submit" class="btn btn-primary">Search</button>
        </form>
    </div>
</body>
</html>
