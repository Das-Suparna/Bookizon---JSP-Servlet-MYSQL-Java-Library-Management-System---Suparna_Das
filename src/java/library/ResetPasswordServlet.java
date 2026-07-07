package library;

import lib.BookizonStaff;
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
import java.io.PrintWriter;

@WebServlet("/ResetPasswordServlet")
public class ResetPasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String newPassword = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // Simple validation
        if (!newPassword.equals(confirmPassword)) {
            response.getWriter().println("<h1>Passwords do not match.</h1>");
            return;
        }

        SessionFactory sessionFactory = null;
        Session session = null;
        Transaction transaction = null;

        try {
            // Initialize Hibernate
            Configuration configuration = new Configuration().configure();
            sessionFactory = configuration.buildSessionFactory();
            session = sessionFactory.openSession();
            transaction = session.beginTransaction();

            // Retrieve the BookizonStaff entity by email
            BookizonStaff staff = (BookizonStaff) session.createQuery("FROM BookizonStaff WHERE emailId = :email")
                                                        .setParameter("email", email)
                                                        .uniqueResult();

            if (staff != null) {
                // Update the password
                staff.setPassword(newPassword);
                session.update(staff);
                transaction.commit();
                response.getWriter().println("<h1>Password updated successfully.</h1>");
            } else {
                response.getWriter().println("<h1>Failed to update password. Email not found.</h1>");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h1>Database Error</h1>");
        } finally {
            // Clean up resources
            if (transaction != null) {
                try { transaction.rollback(); } catch (Exception e) { e.printStackTrace(); }
            }
            if (session != null) session.close();
            if (sessionFactory != null) sessionFactory.close();
        }
    }
}
