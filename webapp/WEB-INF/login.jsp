<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login Page</title>
    <style>
        body {
            text-align: center;
            background-color: rgb(131, 253, 253);
            font-family: Arial, sans-serif;
        }
        .container {
            margin-top: 50px;
        }
        h3 { color: green; }
        .error { color: red; font-weight: bold; }
        select {
            padding: 5px;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

    <div class="container">
        <h1>Login</h1>

        <%
            // --- DATABASE CONNECTION SETTINGS ---
            String dbURL = "jdbc:postgresql://localhost:5432/your_database_name";
            String dbUser = "postgres";
            String dbPass = "your_password";

            String message = "";
            String messageClass = "";

            if ("POST".equalsIgnoreCase(request.getMethod())) {
                
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                String role = request.getParameter("role"); // Getting the user type
                
                String tableName = "";

                // Determine which table to check based on dropdown selection
                if ("customer".equals(role)) {
                    tableName = "customers";
                } else if ("service".equals(role)) {
                    tableName = "service_centers";
                } else if ("delivery".equals(role)) {
                    tableName = "delivery_services";
                }

                if (!tableName.isEmpty()) {
                    Connection con = null;
                    PreparedStatement pst = null;
                    ResultSet rs = null;

                    try {
                        Class.forName("org.postgresql.Driver");
                        con = DriverManager.getConnection(dbURL, dbUser, dbPass);

                        // Securely check if credentials exist
                        String sql = "SELECT * FROM " + tableName + " WHERE username = ? AND password = ?";
                        pst = con.prepareStatement(sql);
                        pst.setString(1, username);
                        pst.setString(2, password);

                        rs = pst.executeQuery();

                        if (rs.next()) {
                            // Login Successful!
                            // You can save user info in session here: session.setAttribute("user", username);
                            message = "Login Successful! Welcome, " + username;
                            messageClass = "h3"; // Success styling
                        } else {
                            message = "Invalid Username or Password";
                            messageClass = "error"; // Error styling
                        }

                    } catch (Exception e) {
                        message = "Error: " + e.getMessage();
                        messageClass = "error";
                    } finally {
                        if (rs != null) try { rs.close(); } catch (SQLException e) {}
                        if (pst != null) try { pst.close(); } catch (SQLException e) {}
                        if (con != null) try { con.close(); } catch (SQLException e) {}
                    }
                } else {
                    message = "Please select a valid user type.";
                    messageClass = "error";
                }
            }
        %>

        <% if (!message.isEmpty()) { %> 
            <p class="<%= messageClass %>"><%= message %></p> 
        <% } %>

        <form action="" method="post">
            <label>Select User Type:</label><br>
            <select name="role">
                <option value="customer">Customer</option>
                <option value="service">Service Center</option>
                <option value="delivery">Delivery Service</option>
            </select><br><br>

            <label>Username</label><br>
            <input type="text" name="username" placeholder="Username" required><br><br>

            <label>Password</label><br>
            <input type="password" name="password" placeholder="Password" required><br><br>

            <input type="submit" value=" Login ">
        </form>

        <br>
        <p>Don't have an account? <a href="customer_signup.jsp">Sign Up Here</a></p>

    </div>

</body>
</html>