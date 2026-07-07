package lib;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;
import org.hibernate.Query; // Use Query from older Hibernate versions (Hibernate 4.x)

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/SearchBooksServlets")
public class SearchBooksServlets extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String search = request.getParameter("search");
        System.out.println("Search parameter received: " + search);

        SessionFactory sessionFactory = null;
        Session session = null;
        Transaction transaction = null;
        List<Books> booksList = null;

        try {
            // Initialize Hibernate
            Configuration configuration = new Configuration().configure();
            sessionFactory = configuration.buildSessionFactory();
            session = sessionFactory.openSession();
            transaction = session.beginTransaction();
            System.out.println("Hibernate Session initialized successfully.");

            // Prepare Hibernate query (non-typed for older Hibernate versions)
            String hql = "FROM Books WHERE bookName LIKE :search";
            Query query = session.createQuery(hql); // Correct form for older Hibernate versions
            query.setParameter("search", "%" + search + "%");
            System.out.println("Executing query: " + hql);

            // Execute query and fetch results
            booksList = query.list();
            System.out.println("Number of books found: " + (booksList != null ? booksList.size() : 0));
            transaction.commit();

            // Set result list as a request attribute
            request.setAttribute("books", booksList);

            // Forward request to JSP page
            request.getRequestDispatcher("searchResultsBooks.jsp").forward(request, response);
        } catch (Exception e) {
            // Log the exception with detailed information
            e.printStackTrace();
            System.out.println("Error occurred while searching for books: " + e.getMessage());

            // Set an error message attribute
            request.setAttribute("errorMessage", "Error occurred while searching for books.");
            // Forward to an error page or handle it appropriately
            request.getRequestDispatcher("errorPage.jsp").forward(request, response);
        } finally {
            // Clean up resources
            if (session != null) {
                session.close();
                System.out.println("Hibernate session closed.");
            }
            if (sessionFactory != null) {
                sessionFactory.close();
                System.out.println("Hibernate sessionFactory closed.");
            }
        }
    }
}
