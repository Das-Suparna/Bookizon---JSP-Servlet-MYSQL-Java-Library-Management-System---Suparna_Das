<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="lib.Members"%>
<%@page import="org.hibernate.Session"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@page import="org.hibernate.Transaction"%>
<%@page import="org.hibernate.cfg.Configuration"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("index.html");
        return;
    }

    // Hibernate variables
    List<Members> membersList = null;
    SessionFactory sessionFactory = null;
    Session hibernateSession = null;
    Transaction transaction = null;

    try {
        // Initialize Hibernate
        Configuration configuration = new Configuration().configure();
        sessionFactory = configuration.buildSessionFactory();
        hibernateSession = sessionFactory.openSession();
        transaction = hibernateSession.beginTransaction();

        // Fetch members using Hibernate
        membersList = hibernateSession.createQuery("FROM Members").list();
        System.out.println("Members fetched: " + membersList.size());  // Debugging line

        transaction.commit();
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (hibernateSession != null) hibernateSession.close();
        if (sessionFactory != null) sessionFactory.close();
    }

    // Set the members list as a request attribute
    request.setAttribute("members", membersList);
%>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Members</title>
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
        <h2 class="mt-3">View Members</h2>
        <table class="table table-striped">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Email</th>
                    <th>Contact No</th>
                    <th>Tenure</th>
                    <th>Fees</th>
                    <th>Payment Status</th>
                    <th>Date Registered</th>
                    <th>Termination Date</th>
                    <th>Refund Amount</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="member" items="${members}">
                    <tr>
                        <td><c:out value="${member.id}" /></td>
                        <td><c:out value="${member.firstName}" /></td>
                        <td><c:out value="${member.lastName}" /></td>
                        <td><c:out value="${member.emailId}" /></td>
                        <td><c:out value="${member.contactNo}" /></td>
                        <td><c:out value="${member.tenure}" /></td>
                        <td><c:out value="${member.fees}" /></td>
                        <td><c:out value="${member.paymentStatus}" /></td>
                        <td><c:out value="${member.dateReg}" /></td>
                        <td><c:out value="${member.terminationDate}" /></td>
                        <td><c:out value="${member.refundAmt}" /></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>
