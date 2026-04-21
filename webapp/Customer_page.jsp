<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.ArrayList" %>

<%
// Security: Prevent browser caching
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);

// ==========================================
// 🛠️ DEV MODE HACK: Force Login for Testing
// ==========================================
if (session.getAttribute("user") == null) {
    // Automatically log me in as this customer if the server restarts
    session.setAttribute("user", "SuyashDong"); 
}
// ==========================================

// 1. Check if user is logged in
String sessionUser = (String) session.getAttribute("user");
if (sessionUser == null) {
    response.sendRedirect("login.jsp");
    return;
}

// 2. Fetch user details from database
String dbURL = "jdbc:postgresql://localhost:5432/Doorstep";
String dbUser = "postgres";
String dbPass = "admin123";

String fullName = "";
String email = "";
String address = "";
String initials = "U";
String errorMessage = "";
ArrayList<String> shopOptions = new ArrayList<>();
Connection con = null;

try {
    Class.forName("org.postgresql.Driver");
    con = DriverManager.getConnection(dbURL, dbUser, dbPass);

    // Fetch data for the logged-in user
    String sql = "SELECT full_name, email, address FROM customers WHERE username = ?";
    PreparedStatement pst = con.prepareStatement(sql);
    pst.setString(1, sessionUser);
    ResultSet rs = pst.executeQuery();

    if (rs.next()) {
        fullName = rs.getString("full_name") != null ? rs.getString("full_name") : "";
        email = rs.getString("email") != null ? rs.getString("email") : "";
        address = rs.getString("address") != null ? rs.getString("address") : "";

        // Logic to get initials for the avatar
        if(!fullName.trim().isEmpty()) {
            String[] nameParts = fullName.trim().split("\\s+");
            if(nameParts.length > 1) {
                initials = nameParts[0].substring(0, 1).toUpperCase() + nameParts[nameParts.length-1].substring(0, 1).toUpperCase();
            } else {
                initials = nameParts[0].substring(0, 1).toUpperCase();
            }
        }
    }
    rs.close();
    pst.close();

    // Fetch Available Shops for the Booking Dropdown
    Statement stShops = con.createStatement();
    ResultSet rsShops = stShops.executeQuery("SELECT username, shop_name, shop_address FROM service_centers");
    while(rsShops.next()) {
        shopOptions.add("<option value='" + rsShops.getString("username") + "'>" + rsShops.getString("shop_name") + " (" + rsShops.getString("shop_address") + ")</option>");
    }
    rsShops.close();
    stShops.close();
    
} catch (Exception e) {
    errorMessage = "Database Error: " + e.getMessage();
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Customer Dashboard | GadgetMedic</title>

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
    flex-wrap: wrap;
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

.radio-group { display: flex; gap: 20px; background: #eee; padding: 10px; border-radius: 12px; width: fit-content; }

button {
    background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%);
    color: white; border: none; padding: 16px; margin-top: 30px;
    border-radius: 12px; font-size: 1.1rem; font-weight: bold;
    cursor: pointer; box-shadow: 0 4px 15px rgba(79, 172, 254, 0.4); transition: 0.3s;
}
button:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(79, 172, 254, 0.6); }

.btn-secondary { background: #f1f2f6; color: #2f3542; box-shadow: none; margin-top: 10px; }
.btn-secondary:hover { background: #dfe4ea; box-shadow: none; color: #000; }

.services-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 15px; margin: 25px 0; }
.service-box { background: #fff; padding: 20px; border-radius: 16px; font-weight: bold; border: 1px solid #eee; transition: 0.3s; text-align: center; }
.service-box:hover { border-color: var(--accent); transform: scale(1.05); background: #f0fffb; }

.step-list { text-align: left; display: inline-block; background: #f8f9fa; padding: 20px; border-radius: 16px; width: 80%; }
.step-list div { margin: 10px 0; font-weight: 500; }

.profile-info { background: #fff; padding: 20px; border-radius: 16px; margin-top: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.03); }
.profile-info p { margin: 10px 0; font-size: 1.05rem; color: #2f3542; }
.profile-info strong { color: #747d8c; display: inline-block; width: 100px; }

.history-card { background: #fff; border-left: 5px solid var(--secondary); padding: 20px; border-radius: 12px; margin-bottom: 20px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
.history-card h3 { margin-top: 0; display: flex; justify-content: space-between; align-items: center; }
.history-card p { margin: 5px 0; color: #485460; font-size: 0.95rem; }

.error-msg { color: #eb3b5a; text-align: center; font-weight: bold; padding: 15px; background: rgba(255,255,255,0.8); border-radius: 12px; margin: 20px auto; max-width: 700px; }

/* NOTIFICATION & TRACKING STYLES */
.btn-track { background: #0984e3; padding: 10px 20px; border-radius: 8px; color: white; border: none; font-weight: bold; cursor: pointer; transition: 0.3s; width: auto; margin-top: 15px; box-shadow: none; display: inline-block; text-decoration: none;}
.btn-track:hover { background: #74b9ff; transform: translateY(-2px); }
.status-msg { background: #e0f2fe; padding: 10px; border-radius: 8px; color: #0984e3; font-weight: 500; font-size: 0.95rem; margin-top: 15px; border-left: 4px solid #0984e3;}
</style>
</head>
<body>

<header><h1>GadgetMedic</h1></header>

<nav class="navbar">
    <a href="#home">Home</a>
    <a href="#profile">Profile</a>
    <a href="#bookrepair">Book Repair</a>
    <a href="#payments">Payments</a>
    <a href="#tracking">Live Tracking</a>
    <a href="#history">Order History</a>
    <a href="login.jsp" style="background: rgba(235, 59, 90, 0.8);">Logout</a>
</nav>

<% if (!errorMessage.isEmpty()) { %>
    <div class="error-msg"><%= errorMessage %></div>
<% } %>

<main>
    <section id="home" class="section">
        <% String firstName = fullName.contains(" ") ? fullName.split(" ")[0] : fullName; %>
        <h2>Welcome back, <%= firstName %>!</h2>
        <p>Premium repair services delivered to your doorstep.</p>

        <div class="services-grid">
            <div class="service-box">📱 Mobiles</div>
            <div class="service-box">💻 Laptops</div>
            <div class="service-box">📟 Tablets</div>
        </div>

        <h3>How we fix it:</h3>
        <div class="step-list">
            <div>1️⃣ Submit your details</div>
            <div>2️⃣ We pick up from your home</div>
            <div>3️⃣ Experts handle the repair</div>
            <div>4️⃣ Secure delivery back to you</div>
        </div>
        <br>

        <button onclick="location.href='#bookrepair'" style="padding: 16px 50px;">
            Start My Repair
        </button>
    </section>

    <section id="profile" class="section">
        <div id="view-profile">
            <h2>Customer Profile</h2>
            <div style="display:flex; align-items:center; gap:20px;">
                <div style="width:70px; height:70px; background:linear-gradient(135deg, var(--secondary), var(--primary)); border-radius:50%; display:flex; align-items:center; justify-content:center; color:white; font-size:24px; font-weight:bold;">
                    <%= initials %>
                </div>
                <div><h3 style="margin:0; font-size: 1.4rem;"><%= fullName %></h3></div>
            </div>

            <div class="profile-info">
                <p><strong>Username:</strong> <%= sessionUser %></p>
                <p><strong>Email:</strong> <%= email %></p>
                <p><strong>Address:</strong> <%= address %></p>
            </div>

            <button onclick="toggleProfileEdit()" style="width: 100%;">Edit Profile</button>
        </div>

        <div id="edit-profile" style="display: none;">
            <h2>Edit Profile</h2>
            <form action="update_profile.jsp" method="POST">
                <label>Full Name</label>
                <input type="text" name="fullname" value="<%= fullName %>" required>
                <label>Username (Cannot be changed)</label>
                <input type="text" name="username" value="<%= sessionUser %>" readonly style="background: #f1f2f6; cursor: not-allowed;">
                <label>Email Address</label>
                <input type="email" name="email" value="<%= email %>" required>
                <label>Residential Address</label>
                <input type="text" name="address" value="<%= address %>" required>
                <button type="submit">Save Changes</button>
                <button type="button" class="btn-secondary" onclick="toggleProfileEdit()">Cancel</button>
            </form>
        </div>
    </section>

    <section id="bookrepair" class="section">
        <h2 style="margin-top:0">Repair Booking</h2>
        <form action="submit_repair.jsp" method="POST">
            
            <label>Select Service Center</label>
            <select name="shop_username" required>
                <option value="">-- Choose a Nearby Store --</option>
                <%= String.join("", shopOptions) %>
            </select>

            <label for="device">Device Category</label>
            <select id="device" name="device" onchange="updateModels()" required>
                <option value="">Choose your gadget</option>
                <option value="mobile">Smartphone</option>
                <option value="laptop">Laptop / PC</option>
                <option value="tablet">Tablet / iPad</option>
            </select>

            <label>Model Details</label>
            <input list="models" id="modelInput" name="model" placeholder="Select category first..." required disabled>
            <datalist id="models"></datalist>

            <label>Problem Description</label>
            <input type="text" name="problem" placeholder="Explain the issue (e.g. Broken screen, battery drain)..." required>

            <label>Pickup Address</label>
            <input type="text" name="pickup_address" value="<%= address %>" required>

            <label>Pickup Location Preference</label>
            <div class="radio-group" style="margin-bottom: 15px;">
                <label style="margin:0"><input type="radio" name="loc_pref" value="registered" checked> Use Registered Address</label>
                <label style="margin:0"><input type="radio" name="loc_pref" value="live"> Use Current Live Location</label>
            </div>

            <div style="display: flex; gap: 15px;">
                <div style="flex: 1;">
                    <label>Preferred Date</label>
                    <input type="date" name="date" style="width: 100%;" required>
                </div>
                <div style="flex: 1;">
                    <label>Preferred Time</label>
                    <input type="time" name="time" style="width: 100%;" required>
                </div>
            </div>

            <label>Payment Preference (To be paid after repair)</label>
            <div class="radio-group">
                <label style="margin:0"><input type="radio" name="payment" value="online" required> Will Pay Online (UPI/QR)</label>
                <label style="margin:0"><input type="radio" name="payment" value="cash"> Cash on Delivery</label>
            </div>

            <button type="submit">Complete Booking</button>
        </form>
    </section>

    <section id="payments" class="section">
        <h2 style="margin-top:0; text-align: center;">Pending Payments</h2>
        <p style="text-align: center; opacity: 0.6; margin-bottom: 30px;">Settle your repair bills securely.</p>

        <%
        if (con != null) {
            try {
                String sqlBilled = "SELECT r.*, s.shop_name FROM repair_orders r JOIN service_centers s ON r.service_center_username = s.username WHERE r.customer_username = ? AND r.status = 'Billed' ORDER BY r.order_id DESC";
                PreparedStatement pstBilled = con.prepareStatement(sqlBilled);
                pstBilled.setString(1, sessionUser);
                ResultSet rsBilled = pstBilled.executeQuery();
                
                boolean hasBills = false;
                while(rsBilled.next()) {
                    hasBills = true;
                    String oId = rsBilled.getString("order_id");
                    String device = rsBilled.getString("device_category") + " (" + rsBilled.getString("device_model") + ")";
                    double cost = rsBilled.getDouble("repair_cost");
        %>
        
        <div class="history-card" id="bill-<%= oId %>" style="border-left-color: #e67e22;">
            <h3>Order #<%= oId %> 
                <span style="background: #ffeaa7; color: #d35400; padding: 5px 10px; border-radius: 8px; font-size: 0.8rem; font-weight: normal;">Pending Payment</span>
            </h3>
            <p><strong>Shop:</strong> <%= rsBilled.getString("shop_name") %></p>
            <p><strong>Device:</strong> <%= device %></p>
            <p style="font-size: 1.2rem; margin-top: 10px; color: #2ecc71;"><strong>Total Due: ₹<%= cost %></strong></p>

            <div style="display: flex; gap: 10px; margin-top: 15px;">
                <button onclick="toggleQR('qr-<%= oId %>')" style="margin-top: 0; flex: 1;">Pay Online (UPI)</button>
                <button class="btn-secondary" style="margin-top: 0; flex: 1;" onclick="payCash('<%= oId %>')">Pay Cash on Delivery</button>
            </div>

            <div id="qr-<%= oId %>" style="display: none; margin-top: 20px; text-align: center; background: #f8f9fa; padding: 20px; border-radius: 12px; border: 1px dashed #b2bec3;">
                <h4 style="margin-top:0;">Scan to Pay ₹<%= cost %></h4>
                <img src="https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=GadgetMedicPayment_<%= oId %>_<%= cost %>" alt="UPI QR Code" style="width: 150px; height: 150px; border-radius: 8px;">
                <p style="font-size: 0.9rem; color: #747d8c; margin-top: 15px;">Use GPay, PhonePe, or Paytm.</p>
                <button style="background: #2ecc71; width: auto; padding: 10px 30px; margin-top: 10px;" onclick="markPaid('<%= oId %>')">✅ I have Paid</button>
            </div>
        </div>

        <%
                }
                if(!hasBills) {
                    out.print("<div style='background: #f8f9fa; border: 1px dashed #ccc; padding: 30px; border-radius: 12px; margin-top: 20px; text-align: center; color: #747d8c;'>No pending payments right now.</div>");
                }
                rsBilled.close();
                pstBilled.close();
            } catch(Exception ex) {
                out.print("<p>Error loading bills.</p>");
            }
        }
        %>
    </section>

    <section id="tracking" class="section" style="text-align:center">
        <h2 style="margin-top:0;">Live Delivery Tracking</h2>
        <p style="opacity: 0.6; margin-bottom: 25px;">Track your active device repair and delivery flow.</p>

        <%
        if (con != null) {
            try {
                // Fetch active orders
                String sqlTrack = "SELECT r.order_id, r.device_category, r.device_model, r.status, s.shop_name FROM repair_orders r JOIN service_centers s ON r.service_center_username = s.username WHERE r.customer_username = ? AND r.status IN ('Pending', 'Accepted', 'Driver Accepted', 'Picked Up', 'Delivered to Shop', 'In Progress') ORDER BY r.order_id DESC";
                PreparedStatement pstTrack = con.prepareStatement(sqlTrack);
                pstTrack.setString(1, sessionUser);
                ResultSet rsTrack = pstTrack.executeQuery();
                
                boolean hasActive = false;
                while(rsTrack.next()) {
                    hasActive = true;
                    String oId = rsTrack.getString("order_id");
                    String sName = rsTrack.getString("shop_name");
                    String status = rsTrack.getString("status");
                    String device = rsTrack.getString("device_category") + " (" + rsTrack.getString("device_model") + ")";
                    
                    // Generate reassuring tracking messages based on the driver's actions!
                    String customerMessage = "";
                    if(status.equals("Pending")) customerMessage = "⏳ Waiting for " + sName + " to approve your repair request.";
                    else if(status.equals("Accepted")) customerMessage = "✅ Request approved! Searching for a nearby delivery agent.";
                    else if(status.equals("Driver Accepted")) customerMessage = "🚗 A delivery agent is assigned and is heading to your location.";
                    else if(status.equals("Picked Up")) customerMessage = "📦 Your device was securely picked up and is en route to " + sName + ".";
                    else if(status.equals("Delivered to Shop")) customerMessage = "🏬 Your device has safely arrived at the service center!";
                    else if(status.equals("In Progress")) customerMessage = "🔧 The technicians at " + sName + " are currently repairing your device.";
        %>
        
        <div class="history-card" style="text-align: left; border-left-color: #0984e3;">
            <h3>Order #<%= oId %> <span style="background: #fff3cd; color: #856404; padding: 5px 10px; border-radius: 8px; font-size: 0.8rem;"><%= status %></span></h3>
            <p><strong>Device:</strong> <%= device %></p>
            <p><strong>Destination:</strong> <%= sName %></p>
            
            <div class="status-msg"><%= customerMessage %></div>
            
            <% if(status.equals("Driver Accepted") || status.equals("Picked Up")) { %>
                <button class="btn-track" onclick="window.location.href='map.jsp'">📍 Open Live GPS Map</button>
            <% } %>
        </div>

        <%
                }
                if(!hasActive) {
                    out.print("<div style='background: #f8f9fa; border: 1px dashed #ccc; padding: 30px; border-radius: 12px; margin-top: 20px; text-align: center; color: #747d8c;'>You have no active orders to track right now.</div>");
                }
                rsTrack.close();
                pstTrack.close();
            } catch(Exception ex) {
                out.print("<p>Error loading tracking info.</p>");
            }
        }
        %>
    </section>

    <section id="history" class="section" style="text-align:center">
        <h2 style="margin-top:0;">Order History</h2>
        <p style="opacity: 0.6; margin-bottom: 25px;">Track your past repair orders here.</p>

        <%
        if (con != null) {
            try {
                String sqlHist = "SELECT r.*, s.shop_name FROM repair_orders r JOIN service_centers s ON r.service_center_username = s.username WHERE r.customer_username = ? AND r.status NOT IN ('Billed', 'Pending', 'Accepted', 'Driver Accepted', 'Picked Up', 'Delivered to Shop', 'In Progress') ORDER BY r.order_id DESC";
                PreparedStatement pstHist = con.prepareStatement(sqlHist);
                pstHist.setString(1, sessionUser);
                ResultSet rsHist = pstHist.executeQuery();
                
                boolean hasHistory = false;
                while(rsHist.next()) {
                    hasHistory = true;
                    String oId = rsHist.getString("order_id");
                    String status = rsHist.getString("status");
                    String sName = rsHist.getString("shop_name");
                    String device = rsHist.getString("device_category") + " (" + rsHist.getString("device_model") + ")";
                    
                    String badgeColor = "#dfe4ea"; String fontColor = "#2f3542";
                    if(status.equals("Rejected")) { badgeColor = "#f8d7da"; fontColor = "#721c24"; }
                    if(status.equals("Paid") || status.equals("Paid (COD)") || status.equals("Completed") || status.equals("Delivered")) { badgeColor = "#d4edda"; fontColor = "#155724"; }
        %>

        <div class="history-card" style="text-align: left;">
            <h3>Order #<%= oId %> <span style="background: <%= badgeColor %>; color: <%= fontColor %>; padding: 5px 10px; border-radius: 8px; font-size: 0.8rem;"><%= status %></span></h3>
            <p><strong>Shop:</strong> <%= sName %></p>
            <p><strong>Device:</strong> <%= device %></p>
            <p><strong>Problem:</strong> <%= rsHist.getString("problem_desc") %></p>
        </div>

        <%
                }
                if(!hasHistory) {
                    out.print("<div style='background: #f8f9fa; border: 1px dashed #ccc; padding: 30px; border-radius: 12px; margin-top: 20px; text-align: center; color: #747d8c;'>No past repairs found.</div>");
                }
                rsHist.close();
                pstHist.close();
            } catch(Exception ex) {
                out.print("<p>Error loading history.</p>");
            }
        }
        %>
    </section>

    <section id="contact" class="section">
        <h2>Get in Touch</h2>
        <p>We are available 24/7 for emergency tech support.</p>
        <div style="background: #eef2f3; padding: 20px; border-radius: 12px; text-align: center;">
            <strong>📧 gadgetmedic91@gmail.com</strong><br><br>
            <strong>📞 +91 98765 43210</strong>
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

    function toggleQR(qrId) {
        const qrBox = document.getElementById(qrId);
        if(qrBox.style.display === "none") {
            qrBox.style.display = "block";
            qrBox.scrollIntoView({ behavior: 'smooth', block: 'center' });
        } else {
            qrBox.style.display = "none";
        }
    }

    function markPaid(orderId) {
        fetch('update_order_status.jsp', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'order_id=' + encodeURIComponent(orderId) + '&status=Paid'
        }).then(response => response.text()).then(result => {
            if(result.trim() === "Success") {
                alert("Payment Successful! Thank you.");
                location.reload();
            } else { alert("Error: " + result); }
        });
    }

    function payCash(orderId) {
        fetch('update_order_status.jsp', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'order_id=' + encodeURIComponent(orderId) + '&status=Paid (COD)'
        }).then(response => response.text()).then(result => {
            if(result.trim() === "Success") {
                alert("Cash payment selected. Please hand over the cash to our delivery agent.");
                location.reload();
            }
        });
    }

    const brandData = {
        mobile: ["Apple iPhone 15 Pro Max", "Apple iPhone 15", "Samsung Galaxy S24 Ultra", "OnePlus 12", "Redmi Note 13 Pro"],
        laptop: ["Apple MacBook Air M3", "Dell XPS 13", "HP Spectre x360", "Lenovo Legion Pro 5", "Asus ROG Zephyrus G14"],
        tablet: ["Apple iPad Pro 12.9-inch", "Samsung Galaxy Tab S9 Ultra", "Lenovo Tab P12", "Xiaomi Pad 6"]
    };

    function updateModels() {
        const category = document.getElementById('device').value;
        const datalist = document.getElementById('models');
        const modelInput = document.getElementById('modelInput');
        datalist.innerHTML = ''; modelInput.value = '';
        if (category && brandData[category]) {
            modelInput.disabled = false;
            modelInput.placeholder = "Start typing your model...";
            brandData[category].forEach(model => {
                const option = document.createElement('option'); option.value = model; datalist.appendChild(option);
            });
        } else {
            modelInput.disabled = true; modelInput.placeholder = "Select category first...";
        }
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