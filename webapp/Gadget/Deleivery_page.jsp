<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    String sessionUser = (String) session.getAttribute("user");
    if (sessionUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String dbURL = "jdbc:postgresql://localhost:5432/Doorstep", dbUser = "postgres", dbPass = "admin123"; 
    String fullName = "", email = "", address = "";

    try {
        Class.forName("org.postgresql.Driver");
        Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);
        String sql = "SELECT full_name, email, address FROM delivery_services WHERE username = ?";
        PreparedStatement pst = con.prepareStatement(sql);
        pst.setString(1, sessionUser);
        ResultSet rs = pst.executeQuery();

        if (rs.next()) {
            fullName = rs.getString("full_name") != null ? rs.getString("full_name") : "";
            email = rs.getString("email") != null ? rs.getString("email") : "";
            address = rs.getString("address") != null ? rs.getString("address") : "";
        }
        con.close();
    } catch (Exception e) {}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Delivery | Gadgetmedic</title>
    <style>
        :root { --primary: #00f2fe; --secondary: #4facfe; --accent: #2ef5c6; --dark: #1e272e; --glass: rgba(255, 255, 255, 0.9); }
        body { font-family: 'Inter', system-ui, sans-serif; margin: 0; background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); background-attachment: fixed; color: var(--dark); text-align: center; }
        header { padding: 30px 20px; }
        header h1 { margin: 0; font-size: 2.5rem; background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; text-transform: uppercase; }
        .navbar { background: rgba(30, 39, 46, 0.95); padding: 15px; position: sticky; top: 0; z-index: 1000; display: flex; justify-content: center; gap: 20px; }
        .navbar a { text-decoration: none; color: #fff; padding: 8px 16px; border-radius: 50px; transition: 0.3s; font-weight: 500;}
        .navbar a:hover { background: var(--accent); color: var(--dark); }
        .section { display: none; max-width: 700px; margin: 40px auto; padding: 40px; background: var(--glass); border-radius: 24px; text-align: left; }
        #home { display: block; text-align: center; }
        .section:target { display: block; } .section:target:not(#home) ~ #home { display: none; }
        input { padding: 14px; border: 2px solid transparent; background: #fff; border-radius: 12px; width: 100%; box-sizing: border-box; margin-top: 5px; margin-bottom: 15px;}
        button { background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%); color: white; border: none; padding: 16px; border-radius: 12px; font-weight: bold; cursor: pointer; width: 100%; margin-top: 10px;}
        .btn-secondary { background: #f1f2f6; color: #2f3542; }
    </style>
</head>
<body>
    <header><h1>Gadgetmedic</h1></header>
    <nav class="navbar">
        <a href="#home">Home</a><a href="#profile">Profile</a><a href="#orders">Routes</a>
        <a href="logout.jsp" style="background: rgba(235, 59, 90, 0.8);">Logout</a>
    </nav>
    <main>
        <section id="home" class="section">
            <h2>Driver Dashboard</h2><p>Welcome, <%= fullName %>!</p>
        </section>
        <section id="profile" class="section">
            <div id="view-profile">
                <h2>Driver Profile</h2>
                <p><strong>Name:</strong> <%= fullName %></p>
                <p><strong>Username:</strong> <%= sessionUser %></p>
                <p><strong>Email:</strong> <%= email %></p>
                <p><strong>Address:</strong> <%= address %></p>
                <button onclick="document.getElementById('view-profile').style.display='none'; document.getElementById('edit-profile').style.display='block';">Edit Profile</button>
            </div>
            <div id="edit-profile" style="display: none;">
                <h2>Edit Details</h2>
                <form action="update_driver_profile.jsp" method="POST">
                    <label>Full Name</label><input type="text" name="fullname" value="<%= fullName %>" required>
                    <label>Username (Locked)</label><input type="text" value="<%= sessionUser %>" readonly style="background:#f1f2f6;">
                    <label>Email</label><input type="email" name="email" value="<%= email %>" required>
                    <label>Address</label><input type="text" name="address" value="<%= address %>" required>
                    <button type="submit">Save Changes</button>
                    <button type="button" class="btn-secondary" onclick="document.getElementById('edit-profile').style.display='none'; document.getElementById('view-profile').style.display='block';">Cancel</button>
                </form>
            </div>
        </section>
        <section id="orders" class="section"><h2>Your Routes</h2><p>Active pick-ups and drop-offs will appear here.</p></section>
    </main>
</body>
</html>