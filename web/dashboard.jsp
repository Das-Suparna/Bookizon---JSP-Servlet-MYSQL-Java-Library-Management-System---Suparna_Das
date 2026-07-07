<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="lib.Books, lib.BookizonStaff, lib.Members"%>
<%@page import="org.hibernate.Session, org.hibernate.SessionFactory, org.hibernate.Transaction"%>
<%@page import="org.hibernate.cfg.Configuration"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
    // Get the session
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("index.html");
        return;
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

        .nav-tabs {
            justify-content: center;
            margin-top: 1rem;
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
    // Initialize Hibernate
    SessionFactory hibernateSessionFactory = null;
    Session hibernateSession = null;
    Transaction transaction = null;

    int totalBooks = 0;
    int totalMembers = 0;
    int totalIssued = 0;

    try {
        Configuration configuration = new Configuration().configure();
        hibernateSessionFactory = configuration.buildSessionFactory();
        hibernateSession = hibernateSessionFactory.openSession();
        transaction = hibernateSession.beginTransaction();

        // Query for total books
        totalBooks = ((Long) hibernateSession.createQuery("SELECT COUNT(*) FROM Books").uniqueResult()).intValue();

        // Query for total members
        totalMembers = ((Long) hibernateSession.createQuery("SELECT COUNT(*) FROM Members").uniqueResult()).intValue();

        // Query for total issued books
        totalIssued = ((Long) hibernateSession.createQuery("SELECT COUNT(*) FROM BorrowedBooks").uniqueResult()).intValue();

        transaction.commit();
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (hibernateSession != null) hibernateSession.close();
        if (hibernateSessionFactory != null) hibernateSessionFactory.close();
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
                        <a class="nav-link text-white" href="dashboard.jsp" style="background-color: darkorange;border-radius: 10px;"> <b>ANALYTICS</b></a>
                    </li>
                    <li class="nav-item mx-5">
                        <a class="nav-link text-black" href="dashboardmember.jsp" ><b>MEMBERS</b></a>
                    </li>
                    
                    <li class="nav-item mx-5">
                        <a class="nav-link text-black" href="dashboardbook.jsp"><b>BOOKS</b></a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    <!-- Navigation links -->

    <div class="container-fluid">
        <div class="container mt-4">
            <div class="row">
                <div class="col">
                    <div class="dashboard-card shadow">
                        <h3>Total Books</h3>
                        <p><%= totalBooks %></p>
                    </div>
                </div>
                <div class="col">
                    <div class="dashboard-card shadow">
                        <h3>Total Members</h3>
                        <p><%= totalMembers %></p>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col">
                    <div class="dashboard-card shadow">
                        <h3>Total Issued</h3>
                        <p><%= totalIssued %></p>
                    </div>
                </div>
                <div class="col">
                    <div class="dashboard-card shadow">
                        <h3>Total Revenue</h3>
                        <p>$875,973.91</p> <!-- Static value, update logic if needed -->
                    </div>
                </div>
            </div>
        </div>
    </div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
