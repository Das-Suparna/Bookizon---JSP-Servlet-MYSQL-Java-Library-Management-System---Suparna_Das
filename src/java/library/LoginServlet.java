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
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        SessionFactory sessionFactory = null;
        Session session = null;
        Transaction transaction = null;

        try {
            // Initialize Hibernate
            Configuration configuration = new Configuration().configure();
            sessionFactory = configuration.buildSessionFactory();
            session = sessionFactory.openSession();

            // Query to check credentials
            String hql = "FROM BookizonStaff WHERE emailId = :emailId";
            BookizonStaff staff = (BookizonStaff) session.createQuery(hql)
                                                          .setParameter("emailId", username)
                                                          .uniqueResult();

            if (staff != null && password.equals(staff.getPassword())) {
                // Valid credentials
                HttpSession httpSession = request.getSession();
                httpSession.setAttribute("username", username);
                response.sendRedirect("dashboard.jsp");
            } else {
                // Invalid credentials
                out.println("<h1>Incorrect Username or Password</h1>");
                request.getRequestDispatcher("index.html").include(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h1>Database Error</h1>");
            out.println(e.getMessage());
        } finally {
            if (session != null) session.close();
            if (sessionFactory != null) sessionFactory.close();
        }
    }
}
