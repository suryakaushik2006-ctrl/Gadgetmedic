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
        // Automatically log me in as this service center if the server restarts
        session.setAttribute("user", "AtharvaK"); 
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
    String fullName = "";
    String email = "";
    String shopName = "";
    String shopAddress = "";
    String shopTimings = "";
    String availableServices = "";
    String initials = "S";
    String errorMessage = "";

    Connection con = null;

    try {
        Class.forName("org.postgresql.Driver");
        con = DriverManager.getConnection(dbURL, dbUser, dbPass);
        
        // Fetch Service Center Profile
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
        rs.close();
        pst.close();
        
    } catch (Exception e) {
        errorMessage = "Database Error: " + e.getMessage();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Service Center Dashboard | TechRevive</title>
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

        .profile-info { background: #fff; padding: 20px; border-radius: 16px; margin-top: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.03); }
        .profile-info p { margin: 10px 0; font-size: 1.05rem; color: #2f3542; }
        .profile-info strong { color: #747d8c; display: inline-block; width: 130px; }
        .error-msg { color: #eb3b5a; text-align: center; font-weight: bold; background: #ffeaa7; padding: 10px; border-radius: 8px; margin-bottom: 20px;}

        .order-card { background: #fff; border-left: 5px solid var(--secondary); padding: 20px; border-radius: 12px; margin-bottom: 20px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        .order-card h3 { margin-top: 0; color: var(--dark); display: flex; justify-content: space-between; align-items: center;}
        .order-card .status-badge { background: #ffeaa7; color: #d35400; padding: 5px 10px; border-radius: 8px; font-size: 0.8rem; }
        .order-card .status-progress { background: #fff3cd; color: #856404; padding: 5px 10px; border-radius: 8px; font-size: 0.8rem; }
        .order-card p { margin: 8px 0; color: #485460; font-size: 0.95rem; }
        .action-btns { display: flex; gap: 10px; margin-top: 20px; flex-wrap: wrap;}
        
        .btn-accept { background: #2ecc71; color: white; border: none; padding: 12px; border-radius: 8px; font-weight: bold; cursor: pointer; flex: 1; transition: 0.3s; margin: 0;}
        .btn-accept:hover { background: #27ae60; }
        .btn-reject { background: #e74c3c; color: white; border: none; padding: 12px; border-radius: 8px; font-weight: bold; cursor: pointer; flex: 1; transition: 0.3s; margin: 0;}
        .btn-reject:hover { background: #c0392b; }
        .btn-contact { background: #0984e3; color: white; border: none; padding: 12px; border-radius: 8px; font-weight: bold; cursor: pointer; flex: 1; transition: 0.3s; text-decoration: none; text-align: center; margin: 0;}
        .btn-contact:hover { background: #74b9ff; }

        .history-card { background: #f8f9fa; border: 1px solid #dfe4ea; padding: 20px; border-radius: 12px; margin-bottom: 15px; }
        .history-card h3 { margin-top: 0; color: #2f3542; display: flex; justify-content: space-between; align-items: center;}
        .status-completed { background: #d4edda; color: #155724; padding: 5px 10px; border-radius: 8px; font-size: 0.8rem; border: 1px solid #c3e6cb;}
        .history-card p { margin: 5px 0; color: #747d8c; font-size: 0.9rem; }
    </style>
</head>
<body>
    <header>
        <h1>Gadgetmedic</h1>
    </header>

    <main>
        <nav class="navbar">
            <a href="#home">Home</a>
            <a href="#profile">Profile</a>
            <a href="#orders">Incoming Orders</a>
            <a href="#history">Repair History</a>
            <a href="login.jsp" style="background: rgba(235, 59, 90, 0.8);">Logout</a>
        </nav>

        <% if (!errorMessage.isEmpty()) { %>
            <div class="error-msg"><%= errorMessage %></div>
        <% } %>

        <section id="home" class="section">
            <h2>Dashboard Home</h2>
            <p>Welcome to your service dashboard, <strong><%= shopName %></strong>. Please navigate to 'Incoming Orders' to review new repair requests.</p>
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
            <h2 style="margin-top:0;">Active Workflow</h2>
            
            <%
            if (con != null) {
                try {
                    // UPDATED SQL: Added new Driver/Logistics statuses so the shop sees them
                    String ordersSQL = "SELECT r.*, c.full_name FROM repair_orders r LEFT JOIN customers c ON r.customer_username = c.username WHERE r.service_center_username = ? AND r.status IN ('Pending', 'Accepted', 'Driver Accepted', 'Picked Up', 'Delivered to Shop', 'In Progress', 'Billed') ORDER BY r.order_id DESC";
                    PreparedStatement pstOrders = con.prepareStatement(ordersSQL);
                    pstOrders.setString(1, sessionUser);
                    ResultSet rsOrders = pstOrders.executeQuery();
                    
                    boolean hasOrders = false;
                    while(rsOrders.next()) {
                        hasOrders = true;
                        String oId = rsOrders.getString("order_id");
                        String dCategory = rsOrders.getString("device_category") != null ? rsOrders.getString("device_category") : "";
                        String dModel = rsOrders.getString("device_model") != null ? rsOrders.getString("device_model") : "";
                        String pDesc = rsOrders.getString("problem_desc") != null ? rsOrders.getString("problem_desc") : "";
                        String pAddr = rsOrders.getString("pickup_address") != null ? rsOrders.getString("pickup_address") : "";
                        String oStatus = rsOrders.getString("status") != null ? rsOrders.getString("status") : "Pending";
                        String cName = rsOrders.getString("full_name") != null ? rsOrders.getString("full_name") : "Customer";
                        
                        String fullDevice = dCategory + " (" + dModel + ")";
                        
                        // Safety check for repair_cost in case it wasn't added to DB yet
                        double tempCost = 0.0;
                        try { tempCost = rsOrders.getDouble("repair_cost"); } catch(Exception ignored) {}
            %>
            
            <div class="order-card" id="repair-req-<%= oId %>">
                <h3>Request #<%= oId %> 
                    <% if(oStatus.equals("In Progress")) { %>
                        <span class="status-progress">Repair In Progress</span>
                    <% } else if(oStatus.equals("Billed")) { %>
                        <span class="status-badge" style="background: #e67e22; color: white;">Awaiting Payment</span>
                    <% } else if(oStatus.equals("Pending")) { %>
                        <span class="status-badge">Awaiting Approval</span>
                    <% } else { %>
                        <span class="status-badge" style="background: #e0f2fe; color: #0984e3;"><%= oStatus %></span>
                    <% } %>
                </h3>
                <p><strong>Customer Name:</strong> <%= cName %></p>
                <p><strong>Device:</strong> <%= fullDevice %></p>
                <p><strong>Problem Description:</strong> <%= pDesc %></p>
                <p><strong>Customer Address:</strong> <%= pAddr %></p>
                
                <div class="action-btns" id="actions-<%= oId %>">
                    <a href="tel:+919876543210" class="btn-contact" style="width: 100%; margin-bottom: 10px; display: block;">📞 Call Customer</a>
                    
                    <% if(oStatus.equals("Pending")) { %>
                        <div style="display: flex; gap: 10px; width: 100%;">
                            <button class="btn-accept" onclick="acceptRepair('repair-req-<%= oId %>', '<%= oId %>')">Accept Job</button>
                            <button class="btn-reject" onclick="rejectRepair('repair-req-<%= oId %>', '<%= oId %>')">Reject</button>
                        </div>
                    
                    <% } else if(oStatus.equals("Accepted")) { %>
                        <div style="width: 100%; text-align: center; padding: 10px; background: #f8f9fa; border-radius: 8px; color: #747d8c;">⏳ Waiting for Delivery Agent to accept...</div>

                    <% } else if(oStatus.equals("Driver Accepted")) { %>
                        <div style="width: 100%; text-align: center; padding: 10px; background: #e0f2fe; border-radius: 8px; color: #0984e3;">🚗 Driver is heading to the customer.</div>

                    <% } else if(oStatus.equals("Picked Up")) { %>
                        <div style="width: 100%; text-align: center; padding: 10px; background: #fff3cd; border-radius: 8px; color: #856404;">📦 Device is on the way to your shop!</div>

                    <% } else if(oStatus.equals("Delivered to Shop")) { %>
                        <div style="width: 100%; background: #e0f2fe; padding: 15px; border-radius: 8px; border: 1px solid #0984e3; text-align: center;">
                            <strong style="color: #0984e3;">Device Arrived at Shop!</strong><br>
                            <button class="btn-accept" style="background: #0984e3; width: 100%; margin-top: 10px;" onclick="startRepair('<%= oId %>')">🛠️ Acknowledge Receipt & Start Repair</button>
                        </div>

                    <% } else if(oStatus.equals("In Progress")) { %>
                        <div style="width: 100%; background: #f1f2f6; padding: 15px; border-radius: 8px; margin-top: 10px;">
                            <label style="margin-top:0;">Repair Complete. Enter Cost (₹):</label>
                            <input type="number" id="cost-<%= oId %>" placeholder="e.g. 1500" style="margin-bottom: 10px; width: 100%;">
                            <button class="btn-accept" style="background: #0984e3; width: 100%;" onclick="sendBill(this, 'repair-req-<%= oId %>', '<%= oId %>')">📋 Send Bill to Customer</button>
                        </div>

                    <% } else if(oStatus.equals("Billed")) { %>
                        <p style="color: #e67e22; font-weight: bold; width: 100%; text-align: center; background: #fff3cd; padding: 10px; border-radius: 8px;">⏳ Waiting for customer payment of ₹<%= tempCost %>...</p>
                    <% } %>
                </div>
            </div>
            
            <%
                    }
                    if(!hasOrders) {
                        out.print("<div style='background: #f8f9fa; border: 1px dashed #ccc; padding: 30px; border-radius: 12px; margin-top: 20px; text-align: center; color: #747d8c;'>No incoming requests right now.</div>");
                    }
                    rsOrders.close();
                    pstOrders.close();
                } catch(Exception ex) {
                    out.print("<div class='error-msg'>Error loading orders: " + ex.getMessage() + "</div>");
                }
            }
            %>
        </section>

        <section id="history" class="section">
            <h2 style="margin-top:0;">Repair History</h2>
            <p style="color: #747d8c; margin-bottom: 25px;">A log of your successfully completed shop repairs.</p>
            
            <%
            if (con != null) {
                try {
                    String histSQL = "SELECT r.*, c.full_name FROM repair_orders r LEFT JOIN customers c ON r.customer_username = c.username WHERE r.service_center_username = ? AND r.status IN ('Paid', 'Paid (COD)', 'Completed', 'Delivered') ORDER BY r.order_id DESC";
                    PreparedStatement pstHist = con.prepareStatement(histSQL);
                    pstHist.setString(1, sessionUser);
                    ResultSet rsHist = pstHist.executeQuery();
                    
                    boolean hasHistory = false;
                    while(rsHist.next()) {
                        hasHistory = true;
                        String oId = rsHist.getString("order_id");
                        String dCategory = rsHist.getString("device_category") != null ? rsHist.getString("device_category") : "";
                        String dModel = rsHist.getString("device_model") != null ? rsHist.getString("device_model") : "";
                        String cName = rsHist.getString("full_name") != null ? rsHist.getString("full_name") : "Customer";
                        String status = rsHist.getString("status");
                        
                        double cost = 0.0;
                        try { cost = rsHist.getDouble("repair_cost"); } catch(Exception ignored) {}

                        String dateStr = "Recently";
                        try { 
                            Timestamp ts = rsHist.getTimestamp("created_at"); 
                            if(ts != null) { dateStr = new java.text.SimpleDateFormat("MMM dd, yyyy").format(ts); }
                        } catch(Exception ignored) {}
            %>
            
            <div class="history-card">
                <h3>Order #<%= oId %> <span class="status-completed">Completed</span></h3>
                <p><strong>Date:</strong> <%= dateStr %></p>
                <p><strong>Customer:</strong> <%= cName %></p>
                <p><strong>Device:</strong> <%= dCategory %> (<%= dModel %>)</p>
                <% if(cost > 0) { %>
                    <p style="color: #2ecc71; font-weight: bold; margin-top: 10px;">Payment: ₹<%= cost %> (<%= status %>)</p>
                <% } %>
            </div>
            
            <%
                    }
                    if(!hasHistory) {
                        out.print("<div style='background: #f8f9fa; border: 1px dashed #ccc; padding: 30px; border-radius: 12px; margin-top: 20px; text-align: center; color: #747d8c;'>No completed repairs yet.</div>");
                    }
                    rsHist.close();
                    pstHist.close();
                } catch(Exception ex) {
                    out.print("<div class='error-msg'>Error loading history: " + ex.getMessage() + "</div>");
                }
            }
            %>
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

        function acceptRepair(cardId, orderId) {
            fetch('update_order_status.jsp', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'order_id=' + encodeURIComponent(orderId) + '&status=Accepted'
            }).then(() => location.reload());
        }

        function rejectRepair(cardId, orderId) {
            fetch('update_order_status.jsp', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'order_id=' + encodeURIComponent(orderId) + '&status=Rejected'
            }).then(() => {
                document.getElementById(cardId).style.display = 'none';
            });
        }

        // NEW: Function to move from "Delivered to Shop" into "In Progress"
        function startRepair(orderId) {
            fetch('update_order_status.jsp', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'order_id=' + encodeURIComponent(orderId) + '&status=In Progress'
            }).then(() => location.reload());
        }

        function sendBill(btnElement, cardId, orderId) {
            const cost = document.getElementById('cost-' + orderId).value;
            
            if(!cost || cost <= 0) { 
                alert("Please enter a valid repair cost to send the bill."); 
                return; 
            }

            btnElement.disabled = true;
            btnElement.innerHTML = "Sending...";

            fetch('update_order_status.jsp', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'order_id=' + encodeURIComponent(orderId) + '&status=Billed&cost=' + encodeURIComponent(cost)
            })
            .then(response => response.text())
            .then(result => {
                if(result.trim() === "Success") {
                    alert("Bill sent to customer successfully!");
                    location.reload(); 
                } else {
                    alert("Error: " + result);
                    btnElement.disabled = false;
                    btnElement.innerHTML = "📋 Send Bill to Customer";
                }
            });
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