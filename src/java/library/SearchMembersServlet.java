import lib.Members;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;
import org.hibernate.Query; // Ensure this is the correct import for Hibernate 5.x

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/SearchMembersServlet")
public class SearchMembersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String searchQuery = request.getParameter("search");

        // Initialize Hibernate
        SessionFactory sessionFactory = null;
        Session session = null;
        Transaction transaction = null;

        // Prepare to handle Hibernate operations
        List<Members> membersList = null;

        response.setContentType("text/html");
        PrintWriter out = response.getWriter(); // Initialize PrintWriter

        // Get the session
        HttpSession sessionObj = request.getSession(false); // false means do not create a new session if one does not exist
        String username = null;

        // Check if a session exists and retrieve the username
        if (sessionObj != null) {
            username = (String) sessionObj.getAttribute("username");
        }

        // Redirect to login page if username is not found (user is not logged in)
        if (username == null) {
            response.sendRedirect("index.html");
            return;
        }

        out.println("<!DOCTYPE html>\n" +
                "<html lang=\"en\">\n" +
                "<head>\n" +
                "    <meta charset=\"UTF-8\">\n" +
                "    <title>Search Members</title>\n" +
                "    <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css\" rel=\"stylesheet\" crossorigin=\"anonymous\">\n" +
                "</head>\n" +
                "<body>\n" +
                "     <nav class=\"navbar navbar-expand-lg\" style=\"background-color: #28324e;color: #ffffff;\">\n" +
                "            <div class=\"container-fluid\">\n" +
                "                <span class=\"navbar-brand mb-0 h1\">\n" +
                "                    <h2 class=\"text-white\">\n" +
                "                        <a href=\"dashboard.jsp\" class=\"text-white\">BOOKIZON</a>\n" +
                "                    </h2>\n" +
                "                </span>\n" +
                "                <div class=\"d-flex\">\n" +
                "                    <span class=\"navbar-text me-3 text-white\">Welcome: " + username + "</span>\n" +
                "                    <a href=\"logout.jsp\" class=\"btn btn-danger\">Log Out</a>\n" +
                "                </div>\n" +
                "            </div>\n" +
                "        </nav>");

        out.println("<div class=\"container\">\n" +
                "        <h2 class=\"mt-5\">Member Details</h2><table class=\"table table-striped\">");

        if (searchQuery == null || searchQuery.trim().isEmpty()) {
            out.println("Search query is missing.");
            return;
        }

        try {
            // Initialize Hibernate
            Configuration configuration = new Configuration().configure();
            sessionFactory = configuration.buildSessionFactory();
            session = sessionFactory.openSession();
            transaction = session.beginTransaction();

            // Prepare Hibernate query
            String hql = "FROM Members WHERE emailId = :searchQuery";
            Query query = session.createQuery(hql); // No class parameter
            query.setParameter("searchQuery", searchQuery);

            // Execute query
            membersList = query.list(); // Use .list() for Hibernate 4.x
            transaction.commit();

            // Process the results
            if (membersList != null && !membersList.isEmpty()) {
                for (Members member : membersList) {
                    out.println("<tbody>");
                    out.println("<tr>");
                    out.println("<td>First Name</td>");
                    out.println("<td>" + member.getFirstName() + "</td>");
                    out.println("</tr>");
                    out.println("<tr>");
                    out.println("<td>Last Name</td>");
                    out.println("<td>" + member.getLastName() + "</td>");
                    out.println("</tr>");
                    out.println("<tr>");
                    out.println("<td>Contact No</td>");
                    out.println("<td>" + member.getContactNo() + "</td>");
                    out.println("</tr>");
                    out.println("<tr>");
                    out.println("<td>Email ID</td>");
                    out.println("<td>" + member.getEmailId() + "</td>");
                    out.println("</tr>");
                    out.println("</tbody>");
                }
            } else {
                out.println("No member found with the email: " + searchQuery);
            }
            out.println("</table></div></body></html>");
        } catch (Exception e) {
            // Handle exceptions
            e.printStackTrace();
            out.println("An error occurred: " + e.getMessage());
        } finally {
            // Clean up resources
            if (session != null) session.close();
            if (sessionFactory != null) sessionFactory.close();
        }
    }
}
