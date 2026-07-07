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

@WebServlet("/DeleteMemberServlet")
public class DeleteMemberServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");
        String email = request.getParameter("email");

        SessionFactory sessionFactory = null;
        Session session = null;
        Transaction transaction = null;

        try {
            // Initialize Hibernate
            Configuration configuration = new Configuration().configure();
            sessionFactory = configuration.buildSessionFactory();
            session = sessionFactory.openSession();
            transaction = session.beginTransaction();

            // Retrieve the member to delete based on email
            String hql = "FROM Members WHERE emailId = :email";
            Members member = (Members) session.createQuery(hql)
                                              .setParameter("email", email)
                                              .uniqueResult();
            if (member != null) {
                // Delete the member
                session.delete(member);
                transaction.commit();
                response.sendRedirect("deleteMembers.jsp"); // Redirect to delete members page
            } else {
                request.setAttribute("errorMessage", "No member found with the specified email.");
                request.getRequestDispatcher("deleteMembers.jsp").forward(request, response);
            }

        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
            request.setAttribute("errorMessage", "Failed to delete member: " + e.getMessage());
            request.getRequestDispatcher("deleteMembers.jsp").forward(request, response);
        } finally {
            if (session != null) session.close();
            if (sessionFactory != null) sessionFactory.close();
        }
    }
}
