<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    // 1. Check Session
    String sessionUser = (String) session.getAttribute("user");
    if (sessionUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // 2. Process the Form Submission
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        
        // Grab data from the form
        String newFullName = request.getParameter("fullname");
        String newEmail = request.getParameter("email");
        String newAddress = request.getParameter("address");

        // Database settings - MUST match your pgAdmin exactly
        String dbURL = "jdbc:postgresql://localhost:5432/Doorstep";
        String dbUser = "postgres";
        String dbPass = "admin123";

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);

            // Update database table
            String sql = "UPDATE delivery_services SET full_name = ?, email = ?, address = ? WHERE username = ?";
            PreparedStatement pst = con.prepareStatement(sql);
            
            pst.setString(1, newFullName);
            pst.setString(2, newEmail);
            pst.setString(3, newAddress);
            pst.setString(4, sessionUser);

            int rowsAffected = pst.executeUpdate();
            con.close();

            if (rowsAffected > 0) {
                // Success! Redirect back to the dashboard profile tab
                response.sendRedirect("Delivery_page.jsp#profile");
            } else {
                // Failsafe if the username somehow didn't match
                out.println("<h2>Update Failed</h2>");
                out.println("<p>No matching user found in the database for username: " + sessionUser + "</p>");
                out.println("<a href='Delivery_page.jsp#profile'>Go Back</a>");
            }
            
        } catch (Exception e) {
            // Detailed Error Screen to tell you exactly what broke
            out.println("<div style='font-family: sans-serif; padding: 20px; background: #ffeaa7; border: 2px solid #fdcb6e; border-radius: 10px; max-width: 600px; margin: 50px auto; text-align: center;'>");
            out.println("<h2 style='color: #d63031;'>Database Error Occurred</h2>");
            out.println("<p style='font-weight:bold;'>Error Details:</p>");
            out.println("<p style='color: #2d3436; background: #fff; padding: 10px; border-radius: 5px; text-align: left; word-wrap: break-word;'>" + e.getMessage() + "</p>");
            out.println("<a href='Delivery_page.jsp#profile' style='display:inline-block; margin-top:15px; padding: 10px 20px; background:#0984e3; color:#fff; text-decoration:none; border-radius:5px;'>Return to Dashboard</a>");
            out.println("</div>");
        }
    } else {
        // Direct access redirect
        response.sendRedirect("Delivery_page.jsp");
    }
%>