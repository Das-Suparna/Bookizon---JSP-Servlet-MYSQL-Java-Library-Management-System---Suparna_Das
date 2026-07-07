<%-- 
    Document   : addMember
    Created on : 27 Aug, 2024, 7:38:25 PM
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
    <title>Add Member</title>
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
        <h2 class="mt-3">Add Member</h2>
        <form action="AddMemberServlet" method="post">
            <div class="row">
                <div class="col-md-6 mb-3">
                    <label for="fname" class="form-label">First Name</label>
                    <input type="text" class="form-control" id="fname" name="fname" required>
                </div>
                <div class="col-md-6 mb-3">
                    <label for="lname" class="form-label">Last Name</label>
                    <input type="text" class="form-control" id="lname" name="lname" required>
                </div>
            </div>
           
            <div class=" mb-3">
                <label for="emailid" class="form-label">Email</label>
                <input type="email" class="form-control" id="emailid" name="emailid" required>
            </div>
            
         
             <div class="row">
                 <div class="col-md-6 mb-3">
                <label for="contactno" class="form-label">Contact No</label>
                <input type="number" class="form-control" id="contactno" name="contactno" required>
            </div>
                
              <div class="col-md-6 mb-3">
                <label for="fees" class="form-label">Fees</label>
                <input type="number" step="0.01" class="form-control" id="fees" name="fees" required>
            </div>
            
            
            <div class="row">
            <div class="col-md-6 mb-3">
                <label for="tenure" class="form-label">Tenure</label>
                <input type="number" class="form-control" id="tenure" value="1" readonly name="tenure" required>
            </div>
          <div class="col-md-6 mb-3">
                <label for="paymentstatus" class="form-label">Payment Status</label>
                <input type="text" class="form-control" readonly id="paymentstatus" name="paymentstatus" value="Paid" required>
            </div>
            </div>
            
            

            <%-- Fields for terminationDate and refundAmt are not included, and will be set to null in the servlet --%>

            <button type="submit" class="btn btn-primary">Add Member</button>
        </form>
    </div>
</body>
</html>
