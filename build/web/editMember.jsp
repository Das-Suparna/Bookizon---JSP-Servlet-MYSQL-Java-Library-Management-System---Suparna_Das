<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="lib.Members"%>
<%@page import="org.hibernate.Session"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@page import="org.hibernate.Transaction"%>
<%@page import="org.hibernate.cfg.Configuration"%>

<%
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
    <title>Edit Members</title>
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
                        <a class="nav-link text-white" href="EditMembers.jsp" style="background-color: darkorange;border-radius: 10px;"><b>MEMBERS</b></a>
                    </li>
                    <li class="nav-item mx-5">
                        <a class="nav-link text-black" href="dashboardbook.jsp"><b>BOOKS</b></a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <h2 class="mt-3">Manage Members</h2>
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
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% 
                    List<Members> members = (List<Members>) request.getAttribute("members");
                    for (Members member : members) {
                %>
                <tr>
                    <td><%= member.getId() %></td>
                    <td><%= member.getFirstName() %></td>
                    <td><%= member.getLastName() %></td>
                    <td><%= member.getEmailId() %></td>
                    <td><%= member.getContactNo() %></td>
                    <td><%= member.getTenure() %></td>
                    <td><%= member.getFees() %></td>
                    <td><%= member.getPaymentStatus() %></td>
                    <td><%= member.getDateReg() %></td>
                    <td><%= member.getTerminationDate() %></td>
                    <td><%= member.getRefundAmt() %></td>
                    <td>
                        <!-- Edit Form -->
                        <form action="EditMemberServlet" method="post" style="display:inline;">
                            <input type="hidden" name="id" value="<%= member.getId() %>" />
                            <button type="submit" class="btn btn-warning btn-sm">Edit</button>
                        </form>
                        <!-- Delete Form -->
                        <form action="DeleteMemberServlets" method="post" style="display:inline;">
                            <input type="hidden" name="id" value="<%= member.getId() %>" />
                            <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                        </form>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>
