<%@ page language="java" contentType="text/plain; charset=UTF-8" pageEncoding="UTF-8" trimDirectiveWhitespaces="true"%>
<%@ page import="java.sql.*" %><%
    out.clear();
    String orderId = request.getParameter("order_id");
    String newStatus = request.getParameter("status"); 
    String driverUsername = request.getParameter("driver"); 
    
    if (orderId != null && newStatus != null) {
        String dbURL = "jdbc:postgresql://localhost:5432/Doorstep";
        String dbUser = "postgres";
        String dbPass = "admin123";

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);
            
            if(newStatus.equals("Driver Accepted") && driverUsername != null) {
                // Leg 1: Customer to Shop
                PreparedStatement pst = con.prepareStatement("UPDATE repair_orders SET status = ?, driver_username = ? WHERE order_id = ?");
                pst.setString(1, newStatus); pst.setString(2, driverUsername); pst.setInt(3, Integer.parseInt(orderId.trim()));
                pst.executeUpdate(); pst.close();
            } else if(newStatus.equals("Return Driver Accepted") && driverUsername != null) {
                // Leg 2: Shop to Customer
                PreparedStatement pst = con.prepareStatement("UPDATE repair_orders SET status = ?, return_driver_username = ? WHERE order_id = ?");
                pst.setString(1, newStatus); pst.setString(2, driverUsername); pst.setInt(3, Integer.parseInt(orderId.trim()));
                pst.executeUpdate(); pst.close();
            } else {
                // Standard Status Updates (Picked Up, Delivered, etc.)
                PreparedStatement pst = con.prepareStatement("UPDATE repair_orders SET status = ? WHERE order_id = ?");
                pst.setString(1, newStatus); pst.setInt(2, Integer.parseInt(orderId.trim()));
                pst.executeUpdate(); pst.close();
            }
            out.print("Success");
            con.close();
        } catch (Exception e) { out.print("Database Error: " + e.getMessage()); }
    } else { out.print("Error: Missing data."); }
%>