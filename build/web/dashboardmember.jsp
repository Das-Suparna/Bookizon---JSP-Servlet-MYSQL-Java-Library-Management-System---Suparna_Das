<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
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
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Library Management System Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #ffffff;
        }

        .navbar {
            background-color: #28324e;
            color: #ffffff;
        }
 a {
            text-decoration: none;
            color: black;
        }

        .nav-link {
            color: black;
        }

        .dashboard-card {
            padding: 1.5rem;
            border-radius: 8px;
            text-align: center;
            margin-bottom: 1rem;
        }

        .dashboard-card h3 {
            font-size: 1.5rem;
        }

        .dashboard-card p {
            font-size: 1.2rem;
        }
    </style>
</head>
<body>

<%
    // Initialize the counts
    int totalBooks = 0;
    int totalMembers = 0;
    int totalIssued = 0;

    // Database connection
    try {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/Bookizon", "root", "root");

        // Query to get total books
        Statement stmt1 = con.createStatement();
        ResultSet rs1 = stmt1.executeQuery("SELECT COUNT(*) FROM book");
        if (rs1.next()) {
            totalBooks = rs1.getInt(1);
        }
        rs1.close();
        stmt1.close();

        // Query to get total members
        Statement stmt2 = con.createStatement();
        ResultSet rs2 = stmt2.executeQuery("SELECT COUNT(*) FROM BOOKIZON_STAFF");
        if (rs2.next()) {
            totalMembers = rs2.getInt(1);
        }
        rs2.close();
        stmt2.close();

        // Query to get total issued books
        Statement stmt3 = con.createStatement();
        ResultSet rs3 = stmt3.executeQuery("SELECT COUNT(*) FROM BORROWED_BOOKS");
        if (rs3.next()) {
            totalIssued = rs3.getInt(1);
        }
        rs3.close();
        stmt3.close();

        // Close the connection
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>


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
                <div class="container-fluid">
    <div class="container mt-4">
         <div class="row">
                            <div class="col">
                                <a href="addMember.jsp">
                                    <div class="dashboard-card shadow">
                                        <h3>Add Members</h3>
                                    </div>
                                </a>
                            </div>
                            <div class="col">
                                <a href="viewMembers.jsp">
                                    <div class="dashboard-card shadow">
                                        <h3>View Members</h3>
                                    </div>
                                </a>
                            </div>
                       </div>
                         <div class="row">
                            <div class="col">
                                <a href="searchMembers.jsp">
                                    <div class="dashboard-card shadow">
                                        <h3>Search Members</h3>
                                    </div>
                                </a>
                            </div>
                            <div class="col">
                                <!--<a href="deleteMembers.jsp">-->
                                <a href="editMember.jsp">
                                    <div class="dashboard-card shadow">
                                        <h3>Delete Members</h3>
                                    </div>
                                </a>
                            </div>
                        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
