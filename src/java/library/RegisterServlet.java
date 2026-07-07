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

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String firstname = request.getParameter("firstname");
        String lastname = request.getParameter("lastname");
        String contactno = request.getParameter("contactno");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        SessionFactory sessionFactory = null;
        Session session = null;
        Transaction transaction = null;

        try {
            // Initialize Hibernate
            Configuration configuration = new Configuration().configure();
            sessionFactory = configuration.buildSessionFactory();
            session = sessionFactory.openSession();
            transaction = session.beginTransaction();

            // Create a new BookizonStaff object
            BookizonStaff staff = new BookizonStaff();
            staff.setFirstName(firstname);
            staff.setLastName(lastname);
            staff.setContactNo(contactno);
            staff.setEmailId(email);
            staff.setPassword(password);

            // Save the BookizonStaff object
            session.save(staff);
            transaction.commit();

            // Redirect to the login page upon successful registration
            response.sendRedirect("login.jsp");

        } catch (Exception e) {
            // Handle exceptions
            e.printStackTrace();
            request.setAttribute("errorMessage", "Registration failed: " + e.getMessage());
            request.getRequestDispatcher("register.jsp").forward(request, response);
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
