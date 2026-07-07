<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="lib.Members"%>
<%@page import="org.hibernate.Session"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@page import="org.hibernate.Transaction"%>
<%@page import="org.hibernate.cfg.Configuration"%>

<%
    String idParam = request.getParameter("id");
    int memberId = Integer.parseInt(idParam);

    SessionFactory sessionFactory = null;
    Session hibernateSession = null;
    Transaction transaction = null;

    try {
        // Initialize Hibernate
        Configuration configuration = new Configuration().configure();
        sessionFactory = configuration.buildSessionFactory();
        hibernateSession = sessionFactory.openSession();
        transaction = hibernateSession.beginTransaction();

        // Fetch the member
        Members member = (Members) hibernateSession.get(Members.class, memberId);
        if (member != null) {
            hibernateSession.delete(member);
        }

        transaction.commit();
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (hibernateSession != null) hibernateSession.close();
        if (sessionFactory != null) sessionFactory.close();
    }

    response.sendRedirect("viewMembers.jsp");
%>
