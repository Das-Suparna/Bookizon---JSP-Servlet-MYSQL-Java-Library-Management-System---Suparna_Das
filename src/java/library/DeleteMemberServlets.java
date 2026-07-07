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

@WebServlet("/DeleteMemberServlets")
public class DeleteMemberServlets extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));

        // Initialize Hibernate session and transaction
        SessionFactory sessionFactory = new Configuration().configure().buildSessionFactory();
        Session hibernateSession = sessionFactory.openSession();
        Transaction transaction = null;

        try {
            // Begin transaction
            transaction = hibernateSession.beginTransaction();

            // Fetch the member using the id
          /*  Members member = hibernateSession.get(id);
            
            if (member != null) {
                // Delete the member
                hibernateSession.delete(member);
                // Commit the transaction
                transaction.commit();
            } else {
                // If no member found, rollback transaction
                if (transaction != null) transaction.rollback();
            }
*/
        } catch (Exception e) {
            // Rollback transaction on error
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        } finally {
            // Close the session and session factory
            hibernateSession.close();
            sessionFactory.close();
        }

        // Redirect to the members list page
        response.sendRedirect("EditMembers.jsp");
    }
}
