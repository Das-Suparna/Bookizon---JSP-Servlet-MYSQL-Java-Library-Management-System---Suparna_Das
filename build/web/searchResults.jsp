<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="lib.Members"%>
<%@page import="org.hibernate.Session"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@page import="org.hibernate.Transaction"%>
<%@page import="org.hibernate.cfg.Configuration"%>
<%@page import="org.hibernate.Query"%>

<%
    String searchEmail = request.getParameter("email");
    List<Members> searchResults = null;
    SessionFactory sessionFactory = null;
    Session hibernateSession = null;
    Transaction transaction = null;

    try {
        Configuration configuration = new Configuration().configure();
        sessionFactory = configuration.buildSessionFactory();
        hibernateSession = sessionFactory.openSession();
        transaction = hibernateSession.beginTransaction();

        String hql = "FROM Members WHERE emailId = :emailId";
        org.hibernate.Query query = hibernateSession.createQuery(hql);
        query.setParameter("emailId", searchEmail);
        searchResults = query.list();

        transaction.commit();
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (hibernateSession != null) hibernateSession.close();
        if (sessionFactory != null) sessionFactory.close();
    }

    if (searchResults != null && !searchResults.isEmpty()) {
        out.println("<table class=\"table table-striped\">");
        out.println("    <thead>");
        out.println("        <tr>");
        out.println("            <th>ID</th>");
        out.println("            <th>First Name</th>");
        out.println("            <th>Last Name</th>");
        out.println("            <th>Email</th>");
        out.println("            <th>Contact No</th>");
        out.println("            <th>Tenure</th>");
        out.println("            <th>Fees</th>");
        out.println("            <th>Payment Status</th>");
        out.println("            <th>Date Registered</th>");
        out.println("            <th>Termination Date</th>");
        out.println("            <th>Refund Amount</th>");
        out.println("        </tr>");
        out.println("    </thead>");
        out.println("    <tbody>");
        for (Members member : searchResults) {
            out.println("        <tr>");
            out.println("            <td>" + member.getId() + "</td>");
            out.println("            <td>" + member.getFirstName() + "</td>");
            out.println("            <td>" + member.getLastName() + "</td>");
            out.println("            <td>" + member.getEmailId() + "</td>");
            out.println("            <td>" + member.getContactNo() + "</td>");
            out.println("            <td>" + member.getTenure() + "</td>");
            out.println("            <td>" + member.getFees() + "</td>");
            out.println("            <td>" + member.getPaymentStatus() + "</td>");
            out.println("            <td>" + member.getDateReg() + "</td>");
            out.println("            <td>" + member.getTerminationDate() + "</td>");
            out.println("            <td>" + member.getRefundAmt() + "</td>");
            out.println("        </tr>");
        }
        out.println("    </tbody>");
        out.println("</table>");
    } else {
        out.println("<p>No members found with the provided email.</p>");
    }
%>
