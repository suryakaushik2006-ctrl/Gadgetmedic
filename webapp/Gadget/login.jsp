<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Gadgetmedic</title>
    <style>
        :root {
            --primary: #00f2fe;
            --secondary: #4facfe;
            --accent: #2ef5c6;
            --dark: #1e272e;
            --glass: rgba(255, 255, 255, 0.9);
        }

        body {
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            margin: 0;
            padding: 20px;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            background-attachment: fixed;
            color: var(--dark);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            box-sizing: border-box;
        }

        .container {
            background: var(--glass);
            backdrop-filter: blur(10px);
            width: 100%;
            max-width: 400px;
            padding: 40px;
            border-radius: 24px;
            border: 1px solid rgba(255, 255, 255, 0.5);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            text-align: center;
            animation: slideUp 0.4s ease-out;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h1 {
            margin: 0 0 5px 0;
            font-size: 2.2rem;
            background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-transform: uppercase;
            letter-spacing: -1px;
        }

        h3 {
            color: #485460;
            margin: 0 0 25px 0;
            font-weight: 500;
            font-size: 1rem;
        }
        form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        input[type="text"], 
        input[type="password"],
        select {
            width: 100%;
            padding: 14px;
            border: 2px solid transparent;
            background: #fff;
            border-radius: 12px;
            font-size: 1rem;
            box-shadow: 0 2px 10px rgba(0,0,0,0.03);
            transition: 0.3s;
            box-sizing: border-box;
            color: #485460;
            font-family: inherit;
        }

        input:focus, select:focus {
            outline: none;
            border-color: var(--secondary);
            background: #fdfdfd;
        }

        .btn-login {
            background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%);
            color: white;
            border: none;
            padding: 16px;
            margin-top: 10px;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
            box-shadow: 0 4px 15px rgba(79, 172, 254, 0.4);
            transition: 0.3s;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(79, 172, 254, 0.6);
        }

        .error { 
            color: #eb3b5a; 
            font-weight: 600; 
            font-size: 0.95rem; 
            margin-bottom: 15px; 
            display: block; 
            background: rgba(255,255,255,0.8);
            padding: 10px;
            border-radius: 8px;
        }

        .divider { 
            margin: 25px 0 15px 0; 
            color: #a4b0be; 
            font-size: 0.85rem;
            font-weight: bold; 
            display: flex; 
            align-items: center; 
            justify-content: center; 
        }

        .divider::before, .divider::after { 
            content: ""; 
            flex: 1; 
            border-bottom: 1px solid #dfe4ea; 
            margin: 0 10px; 
        }

        .signup-links {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .btn-link { 
            display: block; 
            width: 100%; 
            padding: 12px 0; 
            text-decoration: none; 
            color: #4facfe; 
            font-weight: 600;
            border: 2px solid #eccc;
            border-color: rgba(79, 172, 254, 0.2);
            border-radius: 12px; 
            background: #fff; 
            box-sizing: border-box; 
            transition: 0.3s; 
        }

        .btn-link:hover { 
            background: #f0f8ff; 
            border-color: #4facfe; 
            transform: translateY(-1px);
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Gadgetmedic</h1>
    <h3>Login to your account</h3>

    <%
        String dbURL = "jdbc:postgresql://localhost:5432/Doorstep";
        String dbUser = "postgres";
        String dbPass = "admin123";
        String msg = "";
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String role = request.getParameter("role");
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String table = "";
          if("customer".equals(role)) table = "customers";
            else if("service".equals(role)) table = "service_centers";
            else if("delivery".equals(role)) table = "delivery_services";
            else if("admin".equals(role)) table = "admins";        
            if(!table.isEmpty()){
                try {
                    Class.forName("org.postgresql.Driver");
                    Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);
                    String sql = "SELECT * FROM " + table + " WHERE username=? AND password=?";
                    PreparedStatement pst = con.prepareStatement(sql);
                    pst.setString(1, username);
                    pst.setString(2, password);
                    ResultSet rs = pst.executeQuery();
                    
                    if(rs.next()) {
                        session.setAttribute("user", username);
                        session.setAttribute("role", role);
                          if ("customer".equals(role)) {
                            response.sendRedirect("Customer_page.jsp");
                        } else if ("service".equals(role)) {
                            response.sendRedirect("Service_page.jsp");
                        } else if ("delivery".equals(role)) {
                            // CHANGED THIS LINE TO MATCH YOUR FILE NAME
                            response.sendRedirect("Deleivery_page.jsp");
                        } else if ("admin".equals(role)) {
                            response.sendRedirect("admin.jsp");
                        }
                    } else {
                        msg = "<span class='error'>Invalid Username or Password</span>";
                    }
                    con.close();
                } catch(Exception e) { 
                    msg = "<span class='error'>Database Error: " + e.getMessage() + "</span>"; 
                }
            } else {
                msg = "<span class='error'>Please select an account type.</span>";
            }
        }
    %>
    <%= msg %>

    <form action="" method="post">
        <select name="role" id="roleSelect" required onchange="checkAdmin()">
            <option value="" disabled selected>Select Account Type</option>
            <option value="customer">Customer</option>
            <option value="service">Service Center Partner</option>
            <option value="delivery">Delivery Partner</option>
            <option value="admin" style="font-weight: bold; color: #eb3b5a;">System Administrator</option>
        </select>
        
        <input type="text" name="username" placeholder="Username" required>
        <input type="password" name="password" id="passInput" placeholder="Password" required>
        
        <button type="submit" class="btn-login" id="loginBtn">Login</button>
    </form>
    
    <div class="divider">OR CREATE ACCOUNT</div>
    
    <div class="signup-links">
        <a href="customer_signup.jsp" class="btn-link">Sign Up as Customer</a>
        <a href="service_signup.jsp" class="btn-link">Sign Up as Service Center</a>
        <a href="delivery_signup.jsp" class="btn-link">Sign Up as Delivery Driver</a>
    </div>
</div>

<script>
    function checkAdmin() {
        const role = document.getElementById("roleSelect").value;
        const btn = document.getElementById("loginBtn");
        const pass = document.getElementById("passInput");
        
        if (role === "admin") {
            btn.style.background = "linear-gradient(to right, #eb3b5a 0%, #fc5c65 100%)";
            btn.style.boxShadow = "0 4px 15px rgba(235, 59, 90, 0.4)";
            btn.innerHTML = "Access Admin Portal";
            pass.placeholder = "Admin Password";
        } else {
            btn.style.background = "linear-gradient(to right, #4facfe 0%, #00f2fe 100%)";
            btn.style.boxShadow = "0 4px 15px rgba(79, 172, 254, 0.4)";
            btn.innerHTML = "Login";
            pass.placeholder = "Password";
        }
    }
</script>
</body>
</html>