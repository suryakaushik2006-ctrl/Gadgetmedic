<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.StringJoiner" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Service Center Sign Up | Repairo</title>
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
            max-width: 450px;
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
            margin: 0 0 25px 0;
            font-size: 2rem;
            background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-transform: uppercase;
            letter-spacing: -1px;
        }

        form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        input[type="text"], 
        input[type="password"], 
        input[type="email"] {
            width: 100%;
            padding: 14px;
            border: 2px solid transparent;
            background: #fff;
            border-radius: 12px;
            font-size: 1rem;
            box-shadow: 0 2px 10px rgba(0,0,0,0.03);
            transition: 0.3s;
            box-sizing: border-box;
        }

        input:focus {
            outline: none;
            border-color: var(--secondary);
            background: #fdfdfd;
        }

        .checkbox-group {
            text-align: left;
            background: #fff;
            padding: 15px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.03);
        }

        .checkbox-group p {
            margin: 0 0 10px 0;
            font-weight: 600;
            color: #485460;
        }

        .checkbox-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            cursor: pointer;
            color: #485460;
        }

        .btn-submit {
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

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(79, 172, 254, 0.6);
        }

        .login-link {
            margin-top: 25px;
            font-size: 0.95rem;
            color: #485460;
            display: block;
        }

        .login-link a {
            color: var(--secondary);
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }

        .login-link a:hover {
            color: var(--primary);
        }
        .msg-box p {
            padding: 10px;
            border-radius: 8px;
            font-weight: 600;
            background: rgba(255,255,255,0.8);
        }
    </style>
</head>
<body>

<div class="container">
    <h1>Partner Sign Up</h1>

    <div class="msg-box">
        <%
            String dbURL = "jdbc:postgresql://localhost:5432/Doorstep";
            String dbUser = "postgres";
            String dbPass = "admin123";
            String msg = "";

            if ("POST".equalsIgnoreCase(request.getMethod())) {
                String[] services = request.getParameterValues("services");
                String sList = "";
                if(services != null) {
                    StringJoiner sj = new StringJoiner(",");
                    for(String s : services) sj.add(s);
                    sList = sj.toString();
                }

                try {
                    Class.forName("org.postgresql.Driver");
                    Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);
                    String sql = "INSERT INTO service_centers (full_name, username, password, email, shop_name, shop_address, shop_timings, available_services) VALUES (?,?,?,?,?,?,?,?)";
                    PreparedStatement pst = con.prepareStatement(sql);
                    pst.setString(1, request.getParameter("fullname"));
                    pst.setString(2, request.getParameter("username"));
                    pst.setString(3, request.getParameter("password"));
                    pst.setString(4, request.getParameter("email"));
                    pst.setString(5, request.getParameter("shopname"));
                    pst.setString(6, request.getParameter("shopaddress"));
                    pst.setString(7, request.getParameter("timings"));
                    pst.setString(8, sList);
                    
                    if(pst.executeUpdate() > 0) msg = "<p style='color:#20bf6b;'>Registration Successful!</p>";
                    con.close();
                } catch(Exception e) { msg = "<p style='color:#eb3b5a;'>" + e.getMessage() + "</p>"; }
            }
        %>
        <%= msg %>
    </div>

    <form action="" method="post">
        <input type="text" name="fullname" placeholder="Owner Full Name" required>
        <input type="text" name="username" placeholder="Username" required>
        <input type="password" name="password" placeholder="Password" required>
        <input type="email" name="email" placeholder="Email Id" required>
        
        <input type="text" name="shopname" placeholder="Shop Name" required>
        <input type="text" name="shopaddress" placeholder="Shop Address" required>
        <input type="text" name="timings" placeholder="Timings (e.g. 9AM - 6PM)" required>

        <div class="checkbox-group">
            <p>Services Available:</p>
            <label><input type="checkbox" name="services" value="Phone"> Phone Repair</label>
            <label><input type="checkbox" name="services" value="Laptop"> Laptop Repair</label>
            <label><input type="checkbox" name="services" value="Tablet"> Tablet Repair</label>
        </div>

        <button type="submit" class="btn-submit">Register Shop</button>
    </form>
    
    <span class="login-link">Already a partner? <a href="login.jsp">Back to Login</a></span>
</div>

</body>
</html>