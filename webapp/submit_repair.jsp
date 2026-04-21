<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String sessionUser = (String) session.getAttribute("user");
    if (sessionUser == null) { response.sendRedirect("login.jsp"); return; }

    String scUsername = request.getParameter("shop_username"); // The shop they chose
    String deviceCategory = request.getParameter("device");
    String deviceModel = request.getParameter("model");
    String problemDesc = request.getParameter("problem");
    String pickupAddress = request.getParameter("pickup_address");
    String paymentMethod = request.getParameter("payment"); 
    
    String dbURL = "jdbc:postgresql://localhost:5432/Doorstep";
    String dbUser = "postgres"; String dbPass = "admin123";

    try {
        Class.forName("org.postgresql.Driver");
        Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);
        
        String sql = "INSERT INTO repair_orders (customer_username, service_center_username, device_category, device_model, problem_desc, pickup_address, payment_method, status) VALUES (?, ?, ?, ?, ?, ?, ?, 'Pending')";
        PreparedStatement pst = con.prepareStatement(sql);
        pst.setString(1, sessionUser);
        pst.setString(2, scUsername);
        pst.setString(3, deviceCategory);
        pst.setString(4, deviceModel);
        pst.setString(5, problemDesc);
        pst.setString(6, pickupAddress);
        pst.setString(7, paymentMethod);
        
        int rowCount = pst.executeUpdate();
        pst.close(); con.close();
        
        if(rowCount > 0) { response.sendRedirect("Customer_page.jsp#history"); } 
        else { response.sendRedirect("Customer_page.jsp#bookrepair"); }
    } catch (Exception e) { response.sendRedirect("Customer_page.jsp#bookrepair"); }
%>