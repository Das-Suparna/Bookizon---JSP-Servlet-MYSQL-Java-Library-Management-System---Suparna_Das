<%-- 
    Document   : logout
    Created on : 9 Sep, 2024, 11:31:06 AM
    Author     : soma
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Invalidate the session if it exists
    if (session != null) {
        session.invalidate(); // Invalidate the session to log the user out
    }
    // Redirect to the login page
    response.sendRedirect("index.html");
%>

