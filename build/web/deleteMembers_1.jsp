<%-- 
    Document   : deleteMembers
    Created on : 27 Aug, 2024, 8:37:00 PM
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
<html>
<head>
    <title>Delete Members</title>
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
   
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
                        <a class="nav-link text-white" href="dashboardmember.jsp" style="background-color: darkorange;border-radius: 10px;"><b>MEMBERS</b></a>
                    </li>
                    
                    <li class="nav-item mx-5">
                        <a class="nav-link text-black" href="dashboardbook.jsp"><b>BOOKS</b></a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>              
                    
    <div class="container">
        
        <h2 class="mt-3">Delete Member</h2><br> 
    <form action="DeleteMemberServlet" method="post">
        <label for="email" class="form-label">Email ID:</label>
        <input type="email" class="form-control" id="email" name="email" required><br><br>
        <input type="submit" value="Delete Member" class="btn btn-danger">
    </form>
    </div>
</body>
</html>

