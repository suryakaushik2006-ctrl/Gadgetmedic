<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // 🛠️ DEV MODE HACK
    if (session.getAttribute("user") == null) {
        session.setAttribute("user", "Driver1"); 
    }

    String sessionUser = (String) session.getAttribute("user");
    if (sessionUser == null) { response.sendRedirect("login.jsp"); return; }

    String dbURL = "jdbc:postgresql://localhost:5432/Doorstep";
    String dbUser = "postgres"; String dbPass = "admin123"; 
    
    String fullName = "", email = "", address = "", initials = "D", errorMessage = "";
    Connection con = null;

    try {
        Class.forName("org.postgresql.Driver");
        con = DriverManager.getConnection(dbURL, dbUser, dbPass);
        PreparedStatement pst = con.prepareStatement("SELECT full_name, email, address FROM delivery_services WHERE username = ?");
        pst.setString(1, sessionUser);
        ResultSet rs = pst.executeQuery();
        if (rs.next()) {
            fullName = rs.getString("full_name") != null ? rs.getString("full_name") : "";
            email = rs.getString("email") != null ? rs.getString("email") : "";
            address = rs.getString("address") != null ? rs.getString("address") : "";
            if(!fullName.trim().isEmpty()) { 
                String[] nameParts = fullName.trim().split("\\s+");
                initials = nameParts.length > 1 ? nameParts[0].substring(0, 1).toUpperCase() + nameParts[nameParts.length-1].substring(0, 1).toUpperCase() : nameParts[0].substring(0, 1).toUpperCase();
            }
        }
        rs.close(); pst.close();
    } catch (Exception e) { errorMessage = "Database Error: " + e.getMessage(); }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Delivery Dashboard | TechRevive</title>
    <style>
        :root { --primary: #00f2fe; --secondary: #4facfe; --accent: #2ef5c6; --dark: #1e272e; --glass: rgba(255, 255, 255, 0.9); }
        body { font-family: 'Inter', system-ui, sans-serif; margin: 0; background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%); background-attachment: fixed; color: var(--dark); text-align: center; }
        header { padding: 30px 20px; } header h1 { margin: 0; font-size: 2.5rem; background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; text-transform: uppercase; }
        .navbar { background: rgba(30, 39, 46, 0.95); padding: 15px; position: sticky; top: 0; z-index: 1000; display: flex; justify-content: center; gap: 20px; }
        .navbar a { text-decoration: none; color: #fff; padding: 8px 16px; border-radius: 50px; transition: 0.3s; font-weight: 500; } .navbar a:hover { background: var(--accent); color: var(--dark); }
        .section { display: none; max-width: 700px; margin: 40px auto; padding: 40px; background: var(--glass); border-radius: 24px; text-align: left; animation: slideUp 0.4s ease-out; box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05); }
        #home { display: block; text-align: center; } .section:target { display: block; } .section:target:not(#home) ~ #home { display: none; }
        @keyframes slideUp { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        form { display: flex; flex-direction: column; } label { font-weight: 600; margin: 15px 0 8px 0; color: #485460; }
        input { padding: 14px; border: 2px solid transparent; background: #fff; border-radius: 12px; width: 100%; box-sizing: border-box; transition: 0.3s; } input:focus { border-color: var(--secondary); outline: none; }
        button { background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%); color: white; border: none; padding: 16px; border-radius: 12px; font-weight: bold; cursor: pointer; width: 100%; margin-top: 10px; transition: 0.3s; } button:hover { transform: translateY(-2px); }
        .btn-secondary { background: #f1f2f6; color: #2f3542; box-shadow: none; }
        .order-card { background: #fff; border-left: 5px solid var(--secondary); padding: 20px; border-radius: 12px; margin-bottom: 20px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        .order-card h3 { margin-top: 0; display: flex; justify-content: space-between; align-items: center;}
        .action-btns { display: flex; gap: 15px; margin-top: 20px; }
        .btn-accept { background: #2ecc71; color: white; border: none; padding: 12px; border-radius: 8px; font-weight: bold; cursor: pointer; flex: 1; margin: 0; box-shadow: none;}
        .btn-reject { background: #e74c3c; color: white; border: none; padding: 12px; border-radius: 8px; font-weight: bold; cursor: pointer; flex: 1; margin: 0; box-shadow: none;}
        .history-card { background: #f8f9fa; border: 1px solid #dfe4ea; padding: 20px; border-radius: 12px; margin-bottom: 15px; }
        .error-msg { color: #eb3b5a; text-align: center; font-weight: bold; padding: 10px; background: #ffeaa7; border-radius: 8px; margin-bottom: 20px;}
    </style>
</head>
<body>
    <header><h1>gadgetmedic</h1></header>
    <nav class="navbar">
        <a href="#home">Home</a><a href="#profile">Profile</a><a href="#orders">Active Deliveries</a><a href="#history">Log</a><a href="login.jsp" style="background: rgba(235, 59, 90, 0.8);">Logout</a>
    </nav>
    
    <main>
        <% if (!errorMessage.isEmpty()) { %><div class="error-msg"><%= errorMessage %></div><% } %>

        <section id="home" class="section">
            <h2>Driver Dashboard</h2>
            <p>Welcome, <strong><%= fullName.split(" ")[0] %></strong>! Navigate to 'Active Deliveries' to manage your routes.</p>
            <div style="margin-top: 30px;"><img src="https://cdn-icons-png.flaticon.com/512/2769/2769339.png" alt="Van" style="width: 150px; opacity: 0.8;"></div>
        </section>

        <section id="profile" class="section">
            <div id="view-profile">
                <h2>Driver Profile</h2>
                <div style="display:flex; align-items:center; gap:20px;">
                    <div style="width:70px; height:70px; background:linear-gradient(135deg, var(--secondary), var(--primary)); border-radius:50%; display:flex; align-items:center; justify-content:center; color:white; font-size:24px; font-weight:bold;"><%= initials %></div>
                    <div><h3 style="margin:0; font-size: 1.4rem;"><%= fullName %></h3></div>
                </div>
                <p><strong>Username:</strong> <%= sessionUser %></p><p><strong>Email:</strong> <%= email %></p><p><strong>Base:</strong> <%= address %></p>
                <button onclick="toggleProfileEdit()">Edit Profile</button>
            </div>
            <div id="edit-profile" style="display: none;">
                <h2>Edit Details</h2>
                <form action="update_driver_profile.jsp" method="POST">
                    <label>Full Name</label><input type="text" name="fullname" value="<%= fullName %>" required>
                    <label>Username</label><input type="text" value="<%= sessionUser %>" readonly style="background:#f1f2f6;">
                    <label>Email</label><input type="email" name="email" value="<%= email %>" required>
                    <label>Base Address</label><input type="text" name="address" value="<%= address %>" required>
                    <button type="submit">Save</button><button type="button" class="btn-secondary" onclick="toggleProfileEdit()">Cancel</button>
                </form>
            </div>
        </section>

        <section id="orders" class="section">
            <h2 style="margin-top:0;">Active Workflow</h2>
            
            <%
            if (con != null) {
                try {
                    // Fetch Leg 1 (Pickup) AND Leg 2 (Return) Offers
                    String offersSQL = "SELECT r.order_id, r.device_category, r.device_model, r.status, r.driver_username, r.return_driver_username, " +
                                       "c.address AS pickup_address, s.shop_name, s.shop_address " +
                                       "FROM repair_orders r " +
                                       "JOIN customers c ON r.customer_username = c.username " +
                                       "JOIN service_centers s ON r.service_center_username = s.username " +
                                       "WHERE r.status IN ('Accepted', 'Paid', 'Paid (COD)') " +
                                       "OR (r.status IN ('Driver Accepted', 'Picked Up') AND r.driver_username = ?) " +
                                       "OR (r.status IN ('Return Driver Accepted', 'Collected for Return') AND r.return_driver_username = ?) " +
                                       "ORDER BY r.order_id ASC";
                    
                    PreparedStatement pstOffers = con.prepareStatement(offersSQL);
                    pstOffers.setString(1, sessionUser);
                    pstOffers.setString(2, sessionUser);
                    ResultSet rsOffers = pstOffers.executeQuery();
                    
                    boolean hasOffers = false;
                    while(rsOffers.next()) {
                        hasOffers = true;
                        String oId = rsOffers.getString("order_id");
                        String status = rsOffers.getString("status");
                        String dCategory = rsOffers.getString("device_category");
                        String dModel = rsOffers.getString("device_model");
                        String cAddress = rsOffers.getString("pickup_address");
                        String sName = rsOffers.getString("shop_name");
                        String sAddress = rsOffers.getString("shop_address");
                        
                        String fullDevice = dCategory + " (" + dModel + ")";
                        
                        // Identify if this is a Pickup or Return Leg
                        boolean isReturnLeg = status.equals("Paid") || status.equals("Paid (COD)") || status.equals("Return Driver Accepted") || status.equals("Collected for Return");
                        
                        String origin = isReturnLeg ? sName + " (" + sAddress + ")" : cAddress;
                        String destination = isReturnLeg ? "Customer Home (" + cAddress + ")" : sName + " (" + sAddress + ")";
                        String legType = isReturnLeg ? "Return Delivery" : "Customer Pickup";
            %>
            
            <div class="order-card" id="offer-<%= oId %>">
                <h3>Order #<%= oId %> <span style="background: #e0f2fe; color: #0984e3; padding: 4px 8px; border-radius: 8px; font-size: 0.8rem;"><%= legType %></span></h3>
                <p><strong>Item:</strong> <%= fullDevice %></p>
                <p><strong>Pickup From:</strong> <%= origin %></p>
                <p><strong>Deliver To:</strong> <%= destination %></p>
                
                <div class="action-btns" id="actions-<%= oId %>">
                    <% if(status.equals("Accepted")) { %>
                        <button class="btn-reject" onclick="rejectOffer('offer-<%= oId %>')">Ignore</button>
                        <button class="btn-accept" onclick="updateDriverStatus('<%= oId %>', 'Driver Accepted', '<%= sessionUser %>')">Accept Pickup</button>
                    <% } else if(status.equals("Driver Accepted")) { %>
                        <button class="btn-accept" style="background: #e67e22;" onclick="updateDriverStatus('<%= oId %>', 'Picked Up', null)">📦 Mark as Picked Up</button>
                        <button class="btn-secondary" onclick="window.location.href='map.jsp'">📍 View Map</button>
                    <% } else if(status.equals("Picked Up")) { %>
                        <button class="btn-accept" style="background: #0984e3;" onclick="updateDriverStatus('<%= oId %>', 'Delivered to Shop', null)">🏬 Delivered to Shop</button>
                        <button class="btn-secondary" onclick="window.location.href='map.jsp'">📍 View Map</button>
                    
                    <% } else if(status.equals("Paid") || status.equals("Paid (COD)")) { %>
                        <button class="btn-reject" onclick="rejectOffer('offer-<%= oId %>')">Ignore</button>
                        <button class="btn-accept" onclick="updateDriverStatus('<%= oId %>', 'Return Driver Accepted', '<%= sessionUser %>')">Accept Return Job</button>
                    <% } else if(status.equals("Return Driver Accepted")) { %>
                        <button class="btn-accept" style="background: #e67e22;" onclick="updateDriverStatus('<%= oId %>', 'Collected for Return', null)">📦 Collected from Shop</button>
                        <button class="btn-secondary" onclick="window.location.href='map.jsp'">📍 View Map</button>
                    <% } else if(status.equals("Collected for Return")) { %>
                        <button class="btn-accept" style="background: #0984e3;" onclick="updateDriverStatus('<%= oId %>', 'Completed', null)">✅ Delivered to Customer</button>
                        <button class="btn-secondary" onclick="window.location.href='map.jsp'">📍 View Map</button>
                    <% } %>
                </div>
            </div>
            
            <%
                    }
                    if(!hasOffers) { out.print("<div style='background: #f8f9fa; border: 1px dashed #ccc; padding: 30px; border-radius: 12px; text-align: center;'>No active deliveries.</div>"); }
                    rsOffers.close(); pstOffers.close();
                } catch(Exception ex) {}
            }
            %>
        </section>

        <section id="history" class="section">
            <h2 style="margin-top:0;">Logistics Log</h2>
            <%
            if (con != null) {
                try {
                    String histSQL = "SELECT r.order_id, r.device_category, r.status, s.shop_name FROM repair_orders r JOIN service_centers s ON r.service_center_username = s.username WHERE (r.driver_username = ? AND r.status = 'Delivered to Shop') OR (r.return_driver_username = ? AND r.status = 'Completed') ORDER BY r.order_id DESC LIMIT 15";
                    PreparedStatement pstHist = con.prepareStatement(histSQL);
                    pstHist.setString(1, sessionUser);
                    pstHist.setString(2, sessionUser);
                    ResultSet rsHist = pstHist.executeQuery();
                    
                    boolean hasHistory = false;
                    while(rsHist.next()) {
                        hasHistory = true;
                        String status = rsHist.getString("status");
                        String route = status.equals("Completed") ? rsHist.getString("shop_name") + " ➔ Customer" : "Customer ➔ " + rsHist.getString("shop_name");
            %>
            <div class="history-card">
                <h3>Order #<%= rsHist.getString("order_id") %> <span style="background: #d4edda; color: #155724; padding: 4px 8px; border-radius: 8px; font-size: 0.8rem;"><%= status %></span></h3>
                <p><strong>Route:</strong> <%= route %></p>
                <p><strong>Item:</strong> <%= rsHist.getString("device_category") %></p>
            </div>
            <%
                    }
                    if(!hasHistory) { out.print("<div style='background: #f8f9fa; border: 1px dashed #ccc; padding: 30px; border-radius: 12px; text-align: center;'>No completed deliveries yet.</div>"); }
                    rsHist.close(); pstHist.close();
                } catch(Exception ex) {}
            }
            %>
        </section>
    </main>

    <script>
        function toggleProfileEdit() {
            const v = document.getElementById('view-profile'); const e = document.getElementById('edit-profile');
            if (v.style.display === 'none') { v.style.display = 'block'; e.style.display = 'none'; } 
            else { v.style.display = 'none'; e.style.display = 'block'; }
        }

        function rejectOffer(cardId) { document.getElementById(cardId).style.display = 'none'; }

        function updateDriverStatus(orderId, newStatus, driverUsername) {
            let bodyData = 'order_id=' + encodeURIComponent(orderId) + '&status=' + encodeURIComponent(newStatus);
            if(driverUsername) { bodyData += '&driver=' + encodeURIComponent(driverUsername); }

            fetch('driver_update_status.jsp', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: bodyData
            }).then(() => {
                location.reload(); 
            });
        }
    </script>
<% if(con != null) { try { con.close(); } catch(Exception e) { } } %>
</body>
</html>