<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.StringJoiner" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Service Centre Sign Up</title>
    <style>
        body {
            text-align: center;
            background-color: rgb(131, 253, 253);
            font-family: Arial, sans-serif;
        }
        h3 { color: green; }
        .error { color: red; }
    </style>
</head>
<body>

    <h1>Sign Up as Service Center</h1>

    <%
        // --- DATABASE CONNECTION & INSERTION LOGIC ---
        String dbURL = "jdbc:postgresql://localhost:5432/your_database_name";
        String dbUser = "postgres";
        String dbPass = "your_password";

        String message = "";

        if ("POST".equalsIgnoreCase(request.getMethod())) {
            
            String fullName = request.getParameter("fullname");
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String email = request.getParameter("email");
            String shopName = request.getParameter("shopname");
            String shopAddress = request.getParameter("shopaddress");
            String timings = request.getParameter("timings");
            
            // Handle Checkboxes
            String[] servicesArr = request.getParameterValues("services");
            String servicesStr = "";
            if (servicesArr != null) {
                StringJoiner sj = new StringJoiner(", ");
                for(String s : servicesArr) {
                    sj.add(s);
                }
                servicesStr = sj.toString();
            }

            Connection con = null;
            PreparedStatement pst = null;

            try {
                Class.forName("org.postgresql.Driver");
                con = DriverManager.getConnection(dbURL, dbUser, dbPass);

                String sql = "INSERT INTO service_centers (full_name, username, password, email, shop_name, shop_address, shop_timings, available_services) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
                pst = con.prepareStatement(sql);
                pst.setString(1, fullName);
                pst.setString(2, username);
                pst.setString(3, password);
                pst.setString(4, email);
                pst.setString(5, shopName);
                pst.setString(6, shopAddress);
                pst.setString(7, timings);
                pst.setString(8, servicesStr);

                int rowCount = pst.executeUpdate();
                if (rowCount > 0) {
                    message = "<h3>Service Center Registered Successfully!</h3>";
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

        <label>Shop Name</label><br>
        <input type="text" name="shopname" placeholder="Shop Name" required><br><br>

        <label>Shop Address</label><br>
        <input type="text" name="shopaddress" placeholder="Shop Address" required><br><br>

        <label>Shop Timings</label><br>
        <input type="text" name="timings" placeholder="9 AM - 9 PM"><br><br>
               
        <h4>Service Available For Repair</h4>

        <label>Phone</label>
        <input type="checkbox" name="services" value="Phone"><br>
        
        <label>Laptop</label>
        <input type="checkbox" name="services" value="Laptop"><br>
        
        <label>Tablet</label>
        <input type="checkbox" name="services" value="Tablet"><br><br>

        <input type="submit" value=" Sign Up ">
    </form>

</body>
</html>