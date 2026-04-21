<%@ page language="java" contentType="text/plain; charset=UTF-8" pageEncoding="UTF-8" trimDirectiveWhitespaces="true"%>
<%@ page import="java.sql.*" %><%
    out.clear();
    String orderId = request.getParameter("order_id");
    String newStatus = request.getParameter("status"); 
    String cost = request.getParameter("cost"); 
    
    // Safety Check: If the browser sent a blank ID, stop immediately
    if (orderId == null || orderId.trim().isEmpty()) {
        out.print("Error: The Order ID is missing. Please refresh the page and try again.");
        return;
    }

    if (newStatus != null) {
        String dbURL = "jdbc:postgresql://localhost:5432/Doorstep";
        String dbUser = "postgres";
        String dbPass = "admin123";

        try {
            Class.forName("org.postgresql.Driver");
            Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);
            PreparedStatement pst;
            
            // If the shop is sending a bill, update the cost AND the status
            if(cost != null && !cost.trim().isEmpty()) {
                String sql = "UPDATE repair_orders SET status = ?, repair_cost = ? WHERE order_id = ?";
                pst = con.prepareStatement(sql);
                pst.setString(1, newStatus);
                pst.setDouble(2, Double.parseDouble(cost));
                pst.setInt(3, Integer.parseInt(orderId.trim()));
            } else {
                // Otherwise, just update the status
                String sql = "UPDATE repair_orders SET status = ? WHERE order_id = ?";
                pst = con.prepareStatement(sql);
                pst.setString(1, newStatus);
                pst.setInt(2, Integer.parseInt(orderId.trim()));
            }
            
            int rowsAffected = pst.executeUpdate();
            if(rowsAffected > 0) { 
                out.print("Success"); 
            } else { 
                out.print("Error: Order #" + orderId + " not found in database."); 
            }
            
            pst.close(); 
            con.close();
        } catch (Exception e) { 
            out.print("Database Error: " + e.getMessage()); 
        }
    } else { 
        out.print("Error: Missing status data."); 
    }
%>