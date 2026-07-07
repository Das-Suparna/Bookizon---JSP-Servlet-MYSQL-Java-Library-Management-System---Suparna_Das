<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="lib.Books, org.hibernate.Session, org.hibernate.SessionFactory, org.hibernate.Transaction, org.hibernate.cfg.Configuration, java.util.List"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
    // Retrieve the username from the session
    String username = (String) session.getAttribute("username");

    // Redirect to the login page if the user is not logged in
    if (username == null) {
        response.sendRedirect("index.html");
        return; // Ensure the code stops executing further
    }
%>
<%
    List<Books> booksList = null;
    SessionFactory sessionFactory = null;
    Session hibernateSession = null;
    Transaction transaction = null;

    try {
        // Initialize Hibernate
        Configuration configuration = new Configuration().configure();
        sessionFactory = configuration.buildSessionFactory();
        hibernateSession = sessionFactory.openSession();
        transaction = hibernateSession.beginTransaction();

        // Fetch the list of books
        booksList = hibernateSession.createQuery("FROM Books").list();
        transaction.commit();
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (hibernateSession != null) hibernateSession.close();
        if (sessionFactory != null) sessionFactory.close();
    }

    request.setAttribute("books", booksList);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Books</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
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
                        <a class="nav-link text-black" href="dashboardmember.jsp" ><b>MEMBERS</b></a>
                    </li>
                    <li class="nav-item mx-5">
                        <a class="nav-link text-white" href="dashboardbook.jsp" style="background-color: darkorange;border-radius: 10px;"><b>BOOKS</b></a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
           
    <div class="container">
        <h2 class="mt-3">View Books</h2>
        <table class="table table-striped">
            <thead>
                <tr>
                    <th>Book ID</th>
                    <th>Book Name</th>
                    <th>Author Name</th>
                    <th>Quantity</th>
                    <th>Price</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="book" items="${books}">
                    <tr>
                        <td><c:out value="${book.bookId}" /></td>
                        <td><c:out value="${book.bookName}" /></td>
                        <td><c:out value="${book.authorName}" /></td>
                        <td><c:out value="${book.quantity}" /></td>
                        <td><c:out value="${book.price}" /></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>
