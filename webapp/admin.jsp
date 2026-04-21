<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    // Security: Prevent browser caching
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // ==========================================
    // 🛠️ DEV MODE HACK: Force Login for Testing
    // ==========================================
    if (session.getAttribute("user") == null) {
        // Automatically log in as Admin
        session.setAttribute("user", "admin"); 
        session.setAttribute("role", "admin");
    }
    // ==========================================

    String sessionUser = (String) session.getAttribute("user");
    if (sessionUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String dbURL = "jdbc:postgresql://localhost:5432/Doorstep";
    String dbUser = "postgres";
    String dbPass = "admin123"; 
    
    Connection con = null;
    String errorMessage = "";

    // Live Statistics Variables
    int totalOrders = 0;
    double totalRevenue = 0.0;
    int totalCustomers = 0;
    int totalShops = 0;

    try {
        Class.forName("org.postgresql.Driver");
        con = DriverManager.getConnection(dbURL, dbUser, dbPass);
        
        Statement st = con.createStatement();
        
        // 1. Get Total Orders
        ResultSet rs1 = st.executeQuery("SELECT COUNT(*) AS c FROM repair_orders");
        if(rs1.next()) totalOrders = rs1.getInt("c");
        rs1.close();

        // 2. Get Total Revenue (From Paid/Completed orders)
        // Safety check in case repair_cost column doesn't exist yet
        try {
            ResultSet rs2 = st.executeQuery("SELECT SUM(repair_cost) AS r FROM repair_orders WHERE status IN ('Paid', 'Paid (COD)', 'Completed', 'Delivered')");
            if(rs2.next()) totalRevenue = rs2.getDouble("r");
            rs2.close();
        } catch(Exception ignored) {}

        // 3. Get Total Customers
        ResultSet rs3 = st.executeQuery("SELECT COUNT(*) AS c FROM customers");
        if(rs3.next()) totalCustomers = rs3.getInt("c");
        rs3.close();

        // 4. Get Total Shops
        ResultSet rs4 = st.executeQuery("SELECT COUNT(*) AS c FROM service_centers");
        if(rs4.next()) totalShops = rs4.getInt("c");
        rs4.close();
        
        st.close();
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
        body { font-family: 'Inter', system-ui, sans-serif; margin: 0; background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); background-attachment: fixed; color: var(--dark); text-align: center; }
        header { padding: 30px 20px; }
        header h1 { margin: 0; font-size: 2.5rem; background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; text-transform: uppercase; }
        .navbar { background: rgba(30, 39, 46, 0.95); padding: 15px; position: sticky; top: 0; z-index: 1000; display: flex; justify-content: center; gap: 20px; box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1); }
        .navbar a { text-decoration: none; color: #fff; padding: 8px 16px; border-radius: 50px; transition: 0.3s; font-weight: 500; }
        .navbar a:hover { background: var(--accent); color: var(--dark); }
        
        /* Adjusted section max-width for Admin tables */
        .section { display: none; max-width: 1000px; margin: 40px auto; padding: 40px; background: var(--glass); border-radius: 24px; text-align: left; animation: slideUp 0.4s ease-out; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05); }
        #home { display: block; text-align: center; }
        .section:target { display: block; } 
        .section:target:not(#home) ~ #home { display: none; }
        @keyframes slideUp { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        
        .error-msg { color: #eb3b5a; text-align: center; font-weight: bold; background: #ffeaa7; padding: 10px; border-radius: 8px; margin-bottom: 20px; max-width: 700px; margin: 20px auto;}

        /* Stats Grid */
        .stats-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin: 30px 0; }
        .stat-box { background: #fff; padding: 25px; border-radius: 16px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); border-bottom: 4px solid var(--secondary); text-align: center; }
        .stat-box h3 { margin: 0; font-size: 2rem; color: var(--dark); }
        .stat-box p { margin: 5px 0 0 0; color: #747d8c; font-weight: 600; text-transform: uppercase; font-size: 0.85rem; }

        /* Data Tables */
        .data-table { width: 100%; border-collapse: collapse; margin-top: 20px; background: #fff; border-radius: 12px; overflow: hidden; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        .data-table th, .data-table td { padding: 15px; text-align: left; border-bottom: 1px solid #f1f2f6; }
        .data-table th { background: #f8f9fa; color: #2f3542; font-weight: 600; text-transform: uppercase; font-size: 0.85rem; }
        .data-table tr:hover { background: #fdfdfd; }
        
        /* Badges */
        .badge { padding: 5px 10px; border-radius: 8px; font-size: 0.8rem; font-weight: bold;}
        .badge-pending { background: #dfe4ea; color: #2f3542; } 
        .badge-active { background: #fff3cd; color: #856404; } 
        .badge-billed { background: #ffeaa7; color: #d35400; } 
        .badge-success { background: #d4edda; color: #155724; }
        .badge-danger { background: #f8d7da; color: #721c24; }

        /* Tab Buttons inside sections */
        .tab-btn { background: #f1f2f6; color: #2f3542; border: none; padding: 10px 20px; border-radius: 8px; font-weight: bold; cursor: pointer; transition: 0.3s; margin-right: 10px; }
        .tab-btn.active { background: var(--secondary); color: white; }
    </style>
</head>
<body>
    <header><h1>Gadgetmedic</h1></header>
    
    <nav class="navbar">
        <a href="#home">Dashboard</a>
        <a href="#orders">Master Order Log</a>
        <a href="#users">User Directory</a>
        <a href="login.jsp" style="background: #eb3b5a;">Logout</a>
    </nav>
    
    <main>
        <% if (!errorMessage.isEmpty()) { %>
            <div class="error-msg"><%= errorMessage %></div>
        <% } %>

        <section id="home" class="section">
            <h2>System Overview</h2>
            <p>Welcome to the central command center. Here is your platform's live performance.</p>
            
            <div class="stats-grid">
                <div class="stat-box">
                    <h3 style="color: #2ecc71;">₹<%= String.format("%.0f", totalRevenue) %></h3>
                    <p>Total Revenue</p>
                </div>
                <div class="stat-box">
                    <h3 style="color: #0984e3;"><%= totalOrders %></h3>
                    <p>Total Orders</p>
                </div>
                <div class="stat-box">
                    <h3 style="color: #9b59b6;"><%= totalCustomers %></h3>
                    <p>Active Customers</p>
                </div>
                <div class="stat-box">
                    <h3 style="color: #e67e22;"><%= totalShops %></h3>
                    <p>Service Centers</p>
                </div>
            </div>
        </section>

        <section id="orders" class="section">
            <h2 style="margin-top:0;">Master Order Log</h2>
            <p style="color: #747d8c; margin-bottom: 20px;">A complete overview of all platform activity.</p>
            
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Customer</th>
                        <th>Service Center</th>
                        <th>Device</th>
                        <th>Cost</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    if (con != null) {
                        try {
                            String orderSQL = "SELECT r.order_id, r.device_category, r.device_model, r.status, r.repair_cost, " +
                                              "c.full_name AS customer_name, s.shop_name " +
                                              "FROM repair_orders r " +
                                              "LEFT JOIN customers c ON r.customer_username = c.username " +
                                              "LEFT JOIN service_centers s ON r.service_center_username = s.username " +
                                              "ORDER BY r.order_id DESC";
                            Statement stOrders = con.createStatement();
                            ResultSet rsOrders = stOrders.executeQuery(orderSQL);
                            
                            boolean hasOrders = false;
                            while(rsOrders.next()) {
                                hasOrders = true;
                                String oId = rsOrders.getString("order_id");
                                String cName = rsOrders.getString("customer_name") != null ? rsOrders.getString("customer_name") : "N/A";
                                String sName = rsOrders.getString("shop_name") != null ? rsOrders.getString("shop_name") : "N/A";
                                String device = rsOrders.getString("device_category") + " (" + rsOrders.getString("device_model") + ")";
                                String status = rsOrders.getString("status");
                                
                                double cost = 0.0;
                                try { cost = rsOrders.getDouble("repair_cost"); } catch(Exception ignored) {}
                                String costStr = cost > 0 ? "₹" + cost : "-";

                                // Determine Badge Color
                                String badgeClass = "badge-pending";
                                if(status.equals("Accepted") || status.equals("In Progress")) badgeClass = "badge-active";
                                else if(status.equals("Billed")) badgeClass = "badge-billed";
                                else if(status.equals("Paid") || status.equals("Paid (COD)") || status.equals("Completed") || status.equals("Delivered")) badgeClass = "badge-success";
                                else if(status.equals("Rejected")) badgeClass = "badge-danger";
                    %>
                    <tr>
                        <td><strong>#<%= oId %></strong></td>
                        <td><%= cName %></td>
                        <td><%= sName %></td>
                        <td><%= device %></td>
                        <td><strong><%= costStr %></strong></td>
                        <td><span class="badge <%= badgeClass %>"><%= status %></span></td>
                    </tr>
                    <%
                            }
                            if(!hasOrders) {
                                out.print("<tr><td colspan='6' style='text-align:center; color:#747d8c;'>No orders found in the system.</td></tr>");
                            }
                            rsOrders.close();
                            stOrders.close();
                        } catch(Exception ex) {
                            out.print("<tr><td colspan='6' style='color:#e74c3c;'>Error loading orders: " + ex.getMessage() + "</td></tr>");
                        }
                    }
                    %>
                </tbody>
            </table>
        </section>

        <section id="users" class="section">
            <h2 style="margin-top:0;">User Directory</h2>
            
            <div style="margin-bottom: 20px;">
                <button class="tab-btn active" onclick="showUserTable('custTable', this)">Customers</button>
                <button class="tab-btn" onclick="showUserTable('shopTable', this)">Service Centers</button>
            </div>

            <table class="data-table" id="custTable">
                <thead>
                    <tr><th>Name</th><th>Username</th><th>Email</th><th>Address</th></tr>
                </thead>
                <tbody>
                    <%
                    if (con != null) {
                        try {
                            Statement stC = con.createStatement();
                            ResultSet rsC = stC.executeQuery("SELECT full_name, username, email, address FROM customers ORDER BY id DESC");
                            while(rsC.next()) {
                    %>
                    <tr>
                        <td><%= rsC.getString("full_name") %></td>
                        <td><span style="background:#f1f2f6; padding:3px 8px; border-radius:6px; font-family:monospace;"><%= rsC.getString("username") %></span></td>
                        <td><%= rsC.getString("email") %></td>
                        <td><%= rsC.getString("address") %></td>
                    </tr>
                    <%      } rsC.close(); stC.close();
                        } catch(Exception ignored) {}
                    }
                    %>
                </tbody>
            </table>

            <table class="data-table" id="shopTable" style="display:none;">
                <thead>
                    <tr><th>Shop Name</th><th>Owner Name</th><th>Username</th><th>Services</th></tr>
                </thead>
                <tbody>
                    <%
                    if (con != null) {
                        try {
                            Statement stS = con.createStatement();
                            ResultSet rsS = stS.executeQuery("SELECT shop_name, full_name, username, available_services FROM service_centers ORDER BY id DESC");
                            while(rsS.next()) {
                    %>
                    <tr>
                        <td><strong><%= rsS.getString("shop_name") %></strong></td>
                        <td><%= rsS.getString("full_name") %></td>
                        <td><span style="background:#f1f2f6; padding:3px 8px; border-radius:6px; font-family:monospace;"><%= rsS.getString("username") %></span></td>
                        <td><%= rsS.getString("available_services") %></td>
                    </tr>
                    <%      } rsS.close(); stS.close();
                        } catch(Exception ignored) {}
                    }
                    %>
                </tbody>
            </table>
        </section>

    </main>

    <script>
        // Simple script to toggle between user tables
        function showUserTable(tableId, btnElement) {
            // Hide all tables
            document.getElementById('custTable').style.display = 'none';
            document.getElementById('shopTable').style.display = 'none';
            
            // Remove active class from all buttons
            const btns = document.getElementsByClassName('tab-btn');
            for(let i=0; i<btns.length; i++) {
                btns[i].classList.remove('active');
            }
            
            // Show selected table and activate button
            document.getElementById(tableId).style.display = 'table';
            btnElement.classList.add('active');
        }
    </script>
    
<%
    // Ensure DB connection is closed AFTER all queries render
    if(con != null) {
        try { con.close(); } catch(Exception e) { /* ignored */ }
    }
%>
</body>
</html>