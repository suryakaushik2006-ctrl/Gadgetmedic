<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Customer Sign Up</title>
    <style>
        body {
            text-align: center;
            background-color: rgb(131, 253, 253);
            font-family: Arial, sans-serif; /* Added for better readability */
        }
        h3 { color: green; }
        .error { color: red; }
    </style>
</head>
<body>

    <h1>Sign Up as Customer</h1>

    <%
        // --- DATABASE CONNECTION & INSERTION LOGIC ---
        String dbURL = "jdbc:postgresql://localhost:5432/your_database_name";
        String dbUser = "postgres";
        String dbPass = "your_password";

        String message = "";

        // Check if the form has been submitted
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            
            // Get form data
            String fullName = request.getParameter("fullname");
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String email = request.getParameter("email");
            String address = request.getParameter("address");

            Connection con = null;
            PreparedStatement pst = null;

            try {
                Class.forName("org.postgresql.Driver");
                con = DriverManager.getConnection(dbURL, dbUser, dbPass);

                String sql = "INSERT INTO customers (full_name, username, password, email, address) VALUES (?, ?, ?, ?, ?)";
                pst = con.prepareStatement(sql);
                pst.setString(1, fullName);
                pst.setString(2, username);
                pst.setString(3, password);
                pst.setString(4, email);
                pst.setString(5, address);

                int rowCount = pst.executeUpdate();
                if (rowCount > 0) {
                    message = "<h3>Customer Registered Successfully!</h3>";
                }
            } catch (Exception e) {
                message = "<h3 class='error'>Error: " + e.getMessage() + "</h3>";
            } finally {
                if (pst != null) try { pst.close(); } catch (SQLException e) {}
                if (con != null) try { con.close(); } catch (SQLException e) {}
            }
        }
    %>

    <%= message %>

    <form action="" method="post">
        <label>Full name</label><br>
        <input type="text" name="fullname" placeholder="Full name" required><br><br>
           
        <label>Username</label><br>
        <input type="text" name="username" placeholder="Username" required><br><br>

        <label>Password</label><br>
        <input type="password" name="password" placeholder="Password" required><br><br>

        <label>Email Id</label><br>
        <input type="email" name="email" placeholder="Email Id" required><br><br>

        <label>Address</label><br>
        <input type="text" name="address" placeholder="Address" required><br><br>
        
        <input type="submit" value=" Sign Up ">
    </form>
    
    <br><br>
    </body>
</html>