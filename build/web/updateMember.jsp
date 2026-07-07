<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="lib.Members"%>
<%@page import="org.hibernate.Session"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@page import="org.hibernate.Transaction"%>
<%@page import="org.hibernate.cfg.Configuration"%>

<%
    String idParam = request.getParameter("id");
    int memberId = Integer.parseInt(idParam);
    
    String firstName = request.getParameter("firstName");
    String lastName = request.getParameter("lastName");
    String emailId = request.getParameter("emailId");
    String contactNo = request.getParameter("contactNo");
    String tenure = request.getParameter("tenure");
    String fees = request.getParameter("fees");
    String paymentStatus = request.getParameter("paymentStatus");
    String dateReg = request.getParameter("dateReg");
    String terminationDate = request.getParameter("terminationDate");
    String refundAmt = request.getParameter("refundAmt");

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
            member.setFirstName(firstName);
            member.setLastName(lastName);
            member.setEmailId(emailId);
            member.setContactNo(contactNo);
            member.setTenure(tenure);
            member.setFees(fees);
            member.setPaymentStatus(paymentStatus);
            member.setDateReg(dateReg);
            member.setTerminationDate(terminationDate);
            member.setRefundAmt(refundAmt);

            hibernateSession.update(member);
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
