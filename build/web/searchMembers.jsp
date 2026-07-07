<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="lib.Members"%>
<%@page import="org.hibernate.Session"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@page import="org.hibernate.Transaction"%>
<%@page import="org.hibernate.cfg.Configuration"%>
<%@page import="org.hibernate.Query"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Members</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        $(document).ready(function() {
            $('#searchForm').on('submit', function(event) {
                event.preventDefault(); // Prevent the default form submission

                $.ajax({
                    url: 'searchResults.jsp',
                    type: 'GET',
                    data: $(this).serialize(), // Serialize the form data
                    success: function(response) {
                        $('#results').html(response); // Update the results section with the response
                    },
                    error: function(xhr, status, error) {
                        console.error('AJAX Error:', status, error);
                    }
                });
            });
        });
    </script>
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
                <span class="navbar-text me-3 text-white">Welcome: <%= session.getAttribute("username") %></span>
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
        <h2 class="mt-3">Search Members</h2>
        <form id="searchForm" class="mb-4">
            <div class="row">
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="email">Email:</label>
                        <input type="text" id="email" name="email" class="form-control" placeholder="Enter Email">
                    </div>
                </div>
                <div class="col-md-4 d-flex align-items-end">
                    <button type="submit" class="btn btn-primary">Search</button>
                </div>
            </div>
        </form>

        <!-- This is where the search results will be displayed -->
        <div id="results"></div>
    </div>
</body>
</html>
