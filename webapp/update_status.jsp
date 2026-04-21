<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String orderId = request.getParameter("order_id");
    String newStatus = request.getParameter("status"); // e.g., 'Completed'
    
    if (orderId != null && newStatus != null) {
        String dbURL = "jdbc:postgresql://localhost:5432/Doorstep";
        String dbUser = "postgres";
        String dbPass = "admin123";

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);
            
            String sql = "UPDATE repair_orders SET status = ? WHERE order_id = ?";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, newStatus);
            pst.setInt(2, Integer.parseInt(orderId));
            
            pst.executeUpdate();
            con.close();
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>