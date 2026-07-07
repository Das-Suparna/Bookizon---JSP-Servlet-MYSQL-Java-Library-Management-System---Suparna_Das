package library;

import lib.Members;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.util.Calendar;

@WebServlet("/AddMemberServlet")
public class AddMemberServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String firstName = request.getParameter("fname");
        String lastName = request.getParameter("lname");
        String emailId = request.getParameter("emailid");
        String contactNo = request.getParameter("contactno");
        int tenure = Integer.parseInt(request.getParameter("tenure"));
        double fees = Double.parseDouble(request.getParameter("fees"));
        String paymentStatus = request.getParameter("paymentstatus");

        // Set the current date as the default for dateReg
        Date dateReg = new Date(Calendar.getInstance().getTimeInMillis());

        SessionFactory sessionFactory = null;
        Session session = null;
        Transaction transaction = null;

        try {
            Configuration configuration = new Configuration().configure();
            sessionFactory = configuration.buildSessionFactory();
            session = sessionFactory.openSession();
            transaction = session.beginTransaction();

            Members member = new Members();
            member.setFirstName(firstName);
            member.setLastName(lastName);
            member.setEmailId(emailId);
            member.setContactNo(contactNo);
            member.setTenure(tenure);
            member.setFees(fees);
            member.setPaymentStatus(paymentStatus);
            member.setDateReg(dateReg);

            session.save(member);
            transaction.commit();

            response.sendRedirect("viewMembers.jsp");
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();  // Log the error details
            throw new ServletException("Error processing request", e);
        } finally {
            if (session != null) session.close();
            if (sessionFactory != null) sessionFactory.close();
        }
    }
}
