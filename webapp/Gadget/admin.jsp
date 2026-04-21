<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    // 1. Verify admin is logged in via session
    String sessionUser = (String) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    
    // Security check: Only allow if logged in AND role is admin
    if (sessionUser == null || !"admin".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    // 2. Fetch Admin details from database
    String dbURL = "jdbc:postgresql://localhost:5432/Doorstep";
    String dbUser = "postgres";
    String dbPass = "admin123"; 
    
    String fullName = "";
    String email = "";
    String initials = "A";
    String errorMessage = "";

    try {
        Class.forName("org.postgresql.Driver");
        Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);
        
        String sql = "SELECT full_name, email FROM admins WHERE username = ?";
        PreparedStatement pst = con.prepareStatement(sql);
        pst.setString(1, sessionUser);
        ResultSet rs = pst.executeQuery();

        if (rs.next()) {
            fullName = rs.getString("full_name") != null ? rs.getString("full_name") : "";
            email = rs.getString("email") != null ? rs.getString("email") : "";
            
            if(!fullName.trim().isEmpty()) {
                String[] nameParts = fullName.trim().split("\\s+");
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
    <title>Admin Dashboard | Gadgetmedic</title>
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
        }

        /* Navbar Styling */
        .navbar {
            background: rgba(30, 39, 46, 0.95);
            backdrop-filter: blur(10px);
            padding: 15px 30px;
            position: sticky;
            top: 0;
            z-index: 1000;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1);
        }

        .navbar h2 {
            margin: 0;
            font-size: 1.5rem;
            background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-transform: uppercase;
            letter-spacing: -1px;
            cursor: pointer;
        }

        .admin-info {
            display: flex;
            align-items: center;
            gap: 20px;
            color: #fff;
            font-weight: 500;
        }

        .logout-btn {
            background: rgba(235, 59, 90, 0.8);
            color: white;
            text-decoration: none;
            padding: 8px 18px;
            border-radius: 50px;
            font-size: 0.9rem;
            transition: 0.3s;
            font-weight: bold;
        }

        .logout-btn:hover { background: rgba(235, 59, 90, 1); transform: translateY(-2px); }

        /* Section Routing Logic */
        .section {
            display: none;
            max-width: 1100px;
            margin: 40px auto;
            padding: 20px;
            animation: slideUp 0.4s ease-out;
        }

        #home { display: block; } /* Show home by default */
        .section:target { display: block; }
        .section:target:not(#home) ~ #home { display: none; }
        #home:target { display: block; } /* Ensure home shows when targeted */

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Dashboard Grid */
        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
        }

        /* Glassmorphism Cards */
        .card {
            background: var(--glass);
            backdrop-filter: blur(5px);
            border-radius: 24px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            padding: 30px 20px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            color: var(--dark);
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            border-color: var(--secondary);
            background: #ffffff;
        }

        .card h3 { margin: 0 0 10px 0; font-size: 1.3rem; color: var(--dark); }
        .card p { margin: 0; color: #747d8c; font-size: 0.95rem; font-weight: 500; }

        /* Inner Page Styles */
        .content-box {
            background: var(--glass);
            backdrop-filter: blur(5px);
            border-radius: 24px;
            border: 1px solid rgba(255, 255, 255, 0.3);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            padding: 40px;
            max-width: 700px;
            margin: 0 auto;
        }

        .back-btn {
            display: inline-block;
            margin-bottom: 20px;
            color: var(--secondary);
            text-decoration: none;
            font-weight: bold;
        }

        .back-btn:hover { text-decoration: underline; }

        /* Form Styles */
        form { display: flex; flex-direction: column; }
        label { font-weight: 600; margin: 15px 0 8px 0; color: #485460; }
        input {
            padding: 14px; border: 2px solid transparent; background: #fff;
            border-radius: 12px; font-size: 1rem; box-shadow: 0 2px 10px rgba(0,0,0,0.03);
            transition: 0.3s; box-sizing: border-box; width: 100%;
        }
        input:focus { outline: none; border-color: var(--secondary); background: #fdfdfd; }

        button.btn-primary {
            background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%);
            color: white; border: none; padding: 16px; margin-top: 30px;
            border-radius: 12px; font-size: 1.1rem; font-weight: bold;
            cursor: pointer; box-shadow: 0 4px 15px rgba(79, 172, 254, 0.4); transition: 0.3s;
        }
        button.btn-primary:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(79, 172, 254, 0.6); }

        .btn-secondary {
            background: #f1f2f6; color: #2f3542; border: none; padding: 16px;
            border-radius: 12px; font-size: 1.1rem; font-weight: bold; cursor: pointer;
            margin-top: 10px; transition: 0.3s;
        }
        .btn-secondary:hover { background: #dfe4ea; color: #000; }

        .profile-info { background: #fff; padding: 20px; border-radius: 16px; margin-top: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.03); }
        .profile-info p { margin: 10px 0; font-size: 1.05rem; color: #2f3542; }
        .profile-info strong { color: #747d8c; display: inline-block; width: 100px; }
        .error-msg { color: #eb3b5a; text-align: center; font-weight: bold; padding: 15px; background: rgba(255,255,255,0.8); border-radius: 12px; margin: 20px auto; max-width: 700px; }
    </style>
</head>
<body>

    <div class="navbar">
        <h2 onclick="location.href='#home'">Gadgetmedic Admin</h2>
        <div class="admin-info">
            <span>Welcome, <%= sessionUser %></span>
            <a href="logout.jsp" class="logout-btn">Logout</a>
        </div>
    </div>

    <% if (!errorMessage.isEmpty()) { %>
        <div class="error-msg"><%= errorMessage %></div>
    <% } %>

    <main>
        <section id="home" class="section">
            <h2 style="text-align: center; margin-bottom: 30px; color: #2c3e50;">System Overview</h2>
            <div class="dashboard">
                <a href="#customers" class="card">
                    <h3>Customers</h3>
                    <p>Manage Users</p>
                </a>
                <a href="#centers" class="card">
                    <h3>Service Centers</h3>
                    <p>Manage Centers</p>
                </a>
                <a href="#agents" class="card">
                    <h3>Delivery Agents</h3>
                    <p>Manage Delivery</p>
                </a>
                <a href="#requests" class="card">
                    <h3>Repair Requests</h3>
                    <p>Track Repairs</p>
                </a>
                <a href="#payments" class="card">
                    <h3>Payments</h3>
                    <p>View Transactions</p>
                </a>
                <a href="#complaints" class="card">
                    <h3>Complaints</h3>
                    <p>Resolve Issues</p>
                </a>
                <a href="#reports" class="card">
                    <h3>Reports</h3>
                    <p>Analytics</p>
                </a>
                <a href="#settings" class="card" style="border-color: var(--secondary);">
                    <h3>Settings</h3>
                    <p>Admin Configurations</p>
                </a>
            </div>
        </section>

        <section id="settings" class="section">
            <div class="content-box">
                <a href="#home" class="back-btn">← Back to Dashboard</a>
                
                <div id="view-profile">
                    <h2>Admin Profile Configuration</h2>
                    <div style="display:flex; align-items:center; gap:20px;">
                        <div style="width:70px; height:70px; background:linear-gradient(135deg, #ff9a9e 0%, #fecfef 99%, #fecfef 100%); border-radius:15px; display:flex; align-items:center; justify-content:center; color:#d63031; font-size:24px; font-weight:bold;">
                            <%= initials %>
                        </div>
                        <div>
                            <h3 style="margin:0; font-size: 1.4rem;"><%= fullName %></h3>
                            <p style="margin:5px 0 0 0; opacity:0.8; font-weight:bold; color: #e74c3c;">System Administrator</p>
                        </div>
                    </div>

                    <div class="profile-info">
                        <p><strong>Username:</strong> <%= sessionUser %></p>
                        <p><strong>Email:</strong> <%= email %></p>
                    </div>
                    
                    <button class="btn-primary" onclick="toggleProfileEdit()" style="width: 100%;">Edit Configuration</button>
                </div>

                <div id="edit-profile" style="display: none;">
                    <h2>Edit Admin Details</h2>
                    <form action="update_admin_profile.jsp" method="POST">
                        <label>Full Name</label>
                        <input type="text" name="fullname" value="<%= fullName %>" required>

                        <label>Username (System ID)</label>
                        <input type="text" name="username" value="<%= sessionUser %>" readonly style="background: #f1f2f6; cursor: not-allowed;">

                        <label>Administrator Email</label>
                        <input type="email" name="email" value="<%= email %>" required>

                        <button type="submit" class="btn-primary">Save Changes</button>
                        <button type="button" class="btn-secondary" onclick="toggleProfileEdit()">Cancel</button>
                    </form>
                </div>
            </div>
        </section>

        <section id="complaints" class="section">
            <div class="content-box">
                <a href="#home" class="back-btn">← Back to Dashboard</a>
                <h2>Customer Complaints</h2>
                <p>A list of active complaints and support tickets will appear here.</p>
            </div>
        </section>

        <section id="reports" class="section">
            <div class="content-box">
                <a href="#home" class="back-btn">← Back to Dashboard</a>
                <h2>System Reports & Analytics</h2>
                <p>Graphs and financial summaries will be displayed here.</p>
            </div>
        </section>
        
        <section id="customers" class="section">
            <div class="content-box">
                <a href="#home" class="back-btn">← Back to Dashboard</a>
                <h2>Manage Customers</h2>
                <p>User database table will go here.</p>
            </div>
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