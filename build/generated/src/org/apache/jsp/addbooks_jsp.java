package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import javax.servlet.http.*;
import javax.servlet.*;

public final class addbooks_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");

    // Get the session
    String username = null;

    // Check if a session exists and retrieve the username
    if (session != null) {
        username = (String) session.getAttribute("username");
    }

    // Redirect to login page if username is not found (user is not logged in)
    if (username == null) {
        response.sendRedirect("index.html");
    }

      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <title>Add Book</title>\n");
      out.write("    \n");
      out.write("    <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css\" rel=\"stylesheet\" crossorigin=\"anonymous\">\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("     <nav class=\"navbar navbar-expand-lg\" style=\"background-color: #28324e;color: #ffffff;\">\n");
      out.write("            <div class=\"container-fluid\">\n");
      out.write("                <span class=\"navbar-brand mb-0 h1\">\n");
      out.write("                    <h2 class=\"text-white\">\n");
      out.write("                        <a href=\"dashboard.jsp\" class=\"text-white\">BOOKIZON</a>\n");
      out.write("                    </h2>\n");
      out.write("                </span>\n");
      out.write("                <div class=\"d-flex\">\n");
      out.write("                    <span class=\"navbar-text me-3 text-white\">Welcome: ");
      out.print( username );
      out.write("</span>\n");
      out.write("                    <a href=\"logout.jsp\" class=\"btn btn-danger\">Log Out</a>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("        </nav>\n");
      out.write("                   \n");
      out.write("     <nav class=\"navbar navbar-expand-lg navbar-light bg-light\">\n");
      out.write("    <div class=\"container-fluid\">\n");
      out.write("        <div class=\"collapse navbar-collapse\" id=\"navbarNav\">\n");
      out.write("            <ul class=\"navbar-nav mx-auto\">\n");
      out.write("                <li class=\"nav-item mx-5\">\n");
      out.write("                    <a class=\"nav-link text-black\" href=\"dashboard.jsp\"><b>ANALYTICS</b></a>\n");
      out.write("                </li>\n");
      out.write("                <li class=\"nav-item mx-5\">\n");
      out.write("                    <a class=\"nav-link text-black\" href=\"dashboardmember.jsp\"><b>MEMBERS</b></a>\n");
      out.write("                </li>\n");
      out.write("                <li class=\"nav-item mx-5  \">\n");
      out.write("                    <a class=\"nav-link text-white \" style=\"background-color: darkorange;border-radius: 10px;\"   href=\"dashboardbook.jsp\"><b>BOOKS</b></a>\n");
      out.write("                </li>\n");
      out.write("            </ul>\n");
      out.write("        </div>\n");
      out.write("    </div>\n");
      out.write("</nav>\n");
      out.write("    <div class=\"container\">\n");
      out.write("        <h2 class=\"mt-3\">Add Book</h2>\n");
      out.write("        <form action=\"AddBookServlets\" method=\"post\">\n");
      out.write("            <div class=\"mb-3\">\n");
      out.write("                <label for=\"bookName\" class=\"form-label\">Book Name</label>\n");
      out.write("                <input type=\"text\" class=\"form-control\" id=\"bookName\" name=\"bookName\" required>\n");
      out.write("            </div>\n");
      out.write("            <div class=\"mb-3\">\n");
      out.write("                <label for=\"authorName\" class=\"form-label\">Author Name</label>\n");
      out.write("                <input type=\"text\" class=\"form-control\" id=\"authorName\" name=\"authorName\" required>\n");
      out.write("            </div>\n");
      out.write("            <div class=\"mb-3\">\n");
      out.write("                <label for=\"quantity\" class=\"form-label\">Quantity</label>\n");
      out.write("                <input type=\"number\" class=\"form-control\" id=\"quantity\" name=\"quantity\" required>\n");
      out.write("            </div>\n");
      out.write("            <div class=\"mb-3\">\n");
      out.write("                <label for=\"price\" class=\"form-label\">Price</label>\n");
      out.write("                <input type=\"number\" step=\"0.01\" class=\"form-control\" id=\"price\" name=\"price\" required>\n");
      out.write("            </div>\n");
      out.write("            <button type=\"submit\" class=\"btn btn-primary\">Add Book</button>\n");
      out.write("        </form>\n");
      out.write("    </div>\n");
      out.write("</body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
