package library;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/TerminateMembershipServlet")
public class TerminateMembershipServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int memberId = -1;
        try {
            // Parse and validate memberId
            memberId = Integer.parseInt(request.getParameter("memberId"));

            // Load the JDBC driver and establish a connection
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            try (Connection con = DriverManager.getConnection("jdbc:derby://localhost:1527/Bookizon", "root", "root")) {
                String query = "DELETE FROM MEMBERS WHERE ID = ?";
                try (PreparedStatement pstmt = con.prepareStatement(query)) {
                    pstmt.setInt(1, memberId);
                    int rowsAffected = pstmt.executeUpdate();

                    // Check if the delete operation was successful
                    if (rowsAffected > 0) {
                        response.sendRedirect("viewMembers.jsp"); // Redirect to view members page
                    } else {
                        // Handle the case where no member was deleted
                        request.setAttribute("errorMessage", "No member found with ID: " + memberId);
                        request.getRequestDispatcher("errorPage.jsp").forward(request, response);
                    }
                }
            }
        } catch (NumberFormatException e) {
            // Handle invalid memberId format
            request.setAttribute("errorMessage", "Invalid member ID format.");
            request.getRequestDispatcher("errorPage.jsp").forward(request, response);
        } catch (Exception e) {
            // Log and handle other exceptions
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while terminating the membership.");
            request.getRequestDispatcher("errorPage.jsp").forward(request, response);
        }
    }
}
