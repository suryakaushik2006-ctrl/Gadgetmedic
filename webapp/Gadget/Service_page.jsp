<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String sessionUser = (String) session.getAttribute("user");
    if (sessionUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String dbURL = "jdbc:postgresql://localhost:5432/Doorstep";
    String dbUser = "postgres";
    String dbPass = "admin123"; 
    String fullName = "";
    String email = "";
    String shopName = "";
    String shopAddress = "";
    String shopTimings = "";
    String availableServices = "";
    String initials = "S";
    String errorMessage = "";
    try {
        Class.forName("org.postgresql.Driver");
        Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);
        String sql = "SELECT full_name, email, shop_name, shop_address, shop_timings, available_services FROM service_centers WHERE username = ?";
        PreparedStatement pst = con.prepareStatement(sql);
        pst.setString(1, sessionUser);
        ResultSet rs = pst.executeQuery();
        if (rs.next()) {
            fullName = rs.getString("full_name") != null ? rs.getString("full_name") : "";
            email = rs.getString("email") != null ? rs.getString("email") : "";
            shopName = rs.getString("shop_name") != null ? rs.getString("shop_name") : "";
            shopAddress = rs.getString("shop_address") != null ? rs.getString("shop_address") : "";
            shopTimings = rs.getString("shop_timings") != null ? rs.getString("shop_timings") : "";
            availableServices = rs.getString("available_services") != null ? rs.getString("available_services") : "";
            if(!shopName.trim().isEmpty()) {
                String[] nameParts = shopName.trim().split("\\s+");
                if(nameParts.length > 1) {
                    initials = nameParts[0].substring(0, 1).toUpperCase() + nameParts[nameParts.length-1].substring(0, 1).toUpperCase();
                } else {
                    initials = nameParts[0].substring(0, 1).toUpperCase();
                }
            }
        }
        con.close();
    } catch (Exception e) {
        errorMessage = "Database Error: " + e.getMessage();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Service Center Dashboard | Repairo</title>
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
            padding: 0;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            background-attachment: fixed;
            color: var(--dark);
            text-align: center;
        }
        header { padding: 30px 20px; }
        header h1 {
            margin: 0;
            font-size: 2.5rem;
            background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-transform: uppercase;
            letter-spacing: -1px;
        }
        .navbar {
            background: rgba(30, 39, 46, 0.95);
            backdrop-filter: blur(10px);
            padding: 15px;
            position: sticky;
            top: 0;
            z-index: 1000;
            display: flex;
            justify-content: center;
            gap: 20px;
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1);
        }
        .navbar a {
            font-weight: 500; text-decoration: none; color: #fff;
            padding: 8px 16px; border-radius: 50px; transition: 0.3s; font-size: 0.9rem;
        }
        .navbar a:hover { background: var(--accent); color: var(--dark); }
        .section {
            display: none; max-width: 700px; margin: 40px auto; padding: 40px;
            background: var(--glass); backdrop-filter: blur(5px); border-radius: 24px;
            border: 1px solid rgba(255, 255, 255, 0.3); box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            text-align: left; animation: slideUp 0.4s ease-out;
        }

        #home { display: block; text-align: center; }
        .section:target { display: block; }
        .section:target:not(#home) ~ #home { display: none; }
        @keyframes slideUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        form { display: flex; flex-direction: column; }
        label { font-weight: 600; margin: 15px 0 8px 0; color: #485460; }
        input, select {
            padding: 14px; border: 2px solid transparent; background: #fff;
            border-radius: 12px; font-size: 1rem; box-shadow: 0 2px 10px rgba(0,0,0,0.03);
            transition: 0.3s; box-sizing: border-box; width: 100%;
        }
        input:focus { outline: none; border-color: var(--secondary); background: #fdfdfd; }

        button {
            background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%);
            color: white; border: none; padding: 16px; margin-top: 30px;
            border-radius: 12px; font-size: 1.1rem; font-weight: bold;
            cursor: pointer; box-shadow: 0 4px 15px rgba(79, 172, 254, 0.4); transition: 0.3s;
        }
        button:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(79, 172, 254, 0.6); }

        .btn-secondary { background: #f1f2f6; color: #2f3542; box-shadow: none; margin-top: 10px; }
        .btn-secondary:hover { background: #dfe4ea; box-shadow: none; color: #000; }

        /* Profile Specific Styles */
        .profile-info { background: #fff; padding: 20px; border-radius: 16px; margin-top: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.03); }
        .profile-info p { margin: 10px 0; font-size: 1.05rem; color: #2f3542; }
        .profile-info strong { color: #747d8c; display: inline-block; width: 130px; }
        .error-msg { color: #eb3b5a; text-align: center; font-weight: bold; }
    </style>
</head>
<body>
    <header>
        <h1>Welcome to Repairo</h1>
    </header>

    <main>
        <nav class="navbar">
            <a href="#home">Home</a>
            <a href="#profile">Profile</a>
            <a href="#orders">Orders</a>
            <a href="#history">History</a>
            <a href="#feedback">Feedback</a>
            <a href="logout.jsp" style="background: rgba(235, 59, 90, 0.8);">Logout</a>
        </nav>

        <% if (!errorMessage.isEmpty()) { %>
            <div class="error-msg"><%= errorMessage %></div>
        <% } %>

        <section id="home" class="section">
            <h2>Dashboard Home</h2>
            <p>Welcome to your service dashboard, <strong><%= shopName %></strong>. Please navigate using the menu above to manage your repair orders.</p>
        </section>

        <section id="profile" class="section">
            <div id="view-profile">
                <h2>Service Center Profile</h2>
                <div style="display:flex; align-items:center; gap:20px;">
                    <div style="width:70px; height:70px; background:linear-gradient(135deg, var(--secondary), var(--primary)); border-radius:15px; display:flex; align-items:center; justify-content:center; color:white; font-size:24px; font-weight:bold;">
                        <%= initials %>
                    </div>
                    <div>
                        <h3 style="margin:0; font-size: 1.4rem;"><%= shopName %></h3>
                        <p style="margin:5px 0 0 0; opacity:0.8; font-weight:500;">Owner: <%= fullName %></p>
                    </div>
                </div>

                <div class="profile-info">
                    <p><strong>Username:</strong> <%= sessionUser %></p>
                    <p><strong>Email:</strong> <%= email %></p>
                    <p><strong>Address:</strong> <%= shopAddress %></p>
                    <p><strong>Timings:</strong> <%= shopTimings %></p>
                    <p><strong>Services:</strong> <%= availableServices %></p>
                </div>
                
                <button onclick="toggleProfileEdit()" style="width: 100%;">Edit Profile</button>
            </div>

            <div id="edit-profile" style="display: none;">
                <h2>Edit Profile Details</h2>
                <form action="update_service_profile.jsp" method="POST">
                    <label>Owner Full Name</label>
                    <input type="text" name="fullname" value="<%= fullName %>" required>

                    <label>Username (Cannot be changed)</label>
                    <input type="text" name="username" value="<%= sessionUser %>" readonly style="background: #f1f2f6; cursor: not-allowed;">

                    <label>Email Address</label>
                    <input type="email" name="email" value="<%= email %>" required>

                    <label>Shop Name</label>
                    <input type="text" name="shopname" value="<%= shopName %>" required>

                    <label>Shop Address</label>
                    <input type="text" name="shopaddress" value="<%= shopAddress %>" required>

                    <label>Shop Timings</label>
                    <input type="text" name="shoptimings" value="<%= shopTimings %>" required>

                    <button type="submit">Save Changes</button>
                    <button type="button" class="btn-secondary" onclick="toggleProfileEdit()">Cancel</button>
                </form>
            </div>
        </section>

        <section id="orders" class="section">
            <h2>Active Orders</h2>
            <p>All current orders assigned to your shop will be displayed here.</p>
        </section>

        <section id="history" class="section">
            <h2>Order History</h2>
            <p>History of past completed repairs.</p>
        </section>

        <section id="feedback" class="section">
            <h2>Customer Feedback</h2>
            <p>Feedback and ratings from your customers will appear here.</p>
        </section>
    </main>
    <script>
        function toggleProfileEdit() {
            const viewSection = document.getElementById('view-profile');
            const editSection = document.getElementById('edit-profile');
            if (viewSection.style.display === 'none') {
                viewSection.style.display = 'block';
                editSection.style.display = 'none';
            } else {
                viewSection.style.display = 'none';
                editSection.style.display = 'block';
            }
        }
    </script>
</body>
</html>