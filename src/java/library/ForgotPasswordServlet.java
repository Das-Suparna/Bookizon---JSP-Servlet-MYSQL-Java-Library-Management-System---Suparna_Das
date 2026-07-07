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

@WebServlet("/ForgotPasswordServlet")
public class ForgotPasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");

        SessionFactory sessionFactory = null;
        Session session = null;
        Transaction transaction = null;

        try {
            // Initialize Hibernate
            Configuration configuration = new Configuration().configure();
            sessionFactory = configuration.buildSessionFactory();
            session = sessionFactory.openSession();

            // Query to check if email exists
            String hql = "FROM BookizonStaff WHERE emailId = :email";
            BookizonStaff staff = (BookizonStaff) session.createQuery(hql)
                                                          .setParameter("email", email)
                                                          .uniqueResult();

            if (staff != null) {
                // Email exists, redirect to reset password page
                response.sendRedirect("ResetPassword.jsp?email=" + email);
            } else {
                // Email does not exist
                response.getWriter().println("<h1>Email not found.</h1>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h1>Database Error</h1>");
        } finally {
            if (session != null) session.close();
            if (sessionFactory != null) sessionFactory.close();
        }
    }
}
