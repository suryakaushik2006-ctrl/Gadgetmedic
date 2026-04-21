<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String sessionUser = (String) session.getAttribute("user");
    if (sessionUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    if ("POST".equalsIgnoreCase(request.getMethod())) {
      String newFullName = request.getParameter("fullname");
        String newEmail = request.getParameter("email");
        String newAddress = request.getParameter("address");
        String dbURL = "jdbc:postgresql://localhost:5432/Doorstep";
        String dbUser = "postgres";
        String dbPass = "admin123";
        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);
            String sql = "UPDATE customers SET full_name = ?, email = ?, address = ? WHERE username = ?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, newFullName);
            pst.setString(2, newEmail);
            pst.setString(3, newAddress);
            pst.setString(4, sessionUser); 
            pst.executeUpdate();
            con.close();
            response.sendRedirect("Customer_page.jsp#profile");            
        } catch (Exception e) {
            out.println("<h2>An error occurred while updating your profile.</h2>");
            out.println("<p>Error details: " + e.getMessage() + "</p>");
            out.println("<a href='Customer_page.jsp#profile'>Go Back</a>");
        }
    } else {
        response.sendRedirect("Customer_page.jsp");
    }
%>