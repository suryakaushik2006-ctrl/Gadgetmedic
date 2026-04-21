<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>



<%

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



try {

Class.forName("org.postgresql.Driver");

Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);


// Fetch data for the logged-in user

String sql = "SELECT full_name, email, address FROM customers WHERE username = ?";

PreparedStatement pst = con.prepareStatement(sql);

pst.setString(1, sessionUser);

ResultSet rs = pst.executeQuery();



if (rs.next()) {

// Retrieve data safely handling nulls

fullName = rs.getString("full_name") != null ? rs.getString("full_name") : "";

email = rs.getString("email") != null ? rs.getString("email") : "";

address = rs.getString("address") != null ? rs.getString("address") : "";


// Logic to get initials for the avatar (e.g., "Surya Kaushik" -> "SK")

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

.service-box { background: #fff; padding: 20px; border-radius: 16px; font-weight: bold; border: 1px solid #eee; transition: 0.3s; }

.service-box:hover { border-color: var(--accent); transform: scale(1.05); background: #f0fffb; }



.step-list { text-align: left; display: inline-block; background: #f8f9fa; padding: 20px; border-radius: 16px; width: 80%; }

.step-list div { margin: 10px 0; font-weight: 500; }



.profile-info { background: #fff; padding: 20px; border-radius: 16px; margin-top: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.03); }

.profile-info p { margin: 10px 0; font-size: 1.05rem; color: #2f3542; }

.profile-info strong { color: #747d8c; display: inline-block; width: 100px; }

.error-msg { color: #eb3b5a; text-align: center; font-weight: bold; padding: 15px; background: rgba(255,255,255,0.8); border-radius: 12px; margin: 20px auto; max-width: 700px; }

</style>

</head>

<body>



<header><h1>GadgetMedic</h1></header>



<nav class="navbar">

<a href="#home">Home</a>

<a href="#profile">Profile</a>

<a href="#bookrepair">Book Repair</a>

<a href="#history">History</a>

<a href="#contact">Contact</a>

<a href="logout.jsp" style="background: rgba(235, 59, 90, 0.8);">Logout</a>

</nav>


<% if (!errorMessage.isEmpty()) { %>

<div class="error-msg"><%= errorMessage %></div>

<% } %>



<main>

<section id="home" class="section">

<%

// Just grab the first name for a friendly greeting!

String firstName = fullName.contains(" ") ? fullName.split(" ")[0] : fullName;

%>

<h2>Welcome back, <%= firstName %>!</h2>

<p>Premium repair services delivered to your doorstep.</p>



<div class="services-grid">

<div class="service-box">Mobiles</div>

<div class="service-box">Laptops</div>

<div class="service-box">Tablets</div>

</div>



<h3>How we fix it:</h3>

<div class="step-list">

<div>1. Submit your details</div>

<div>2. We pick up from your home</div>

<div>3. Experts handle the repair</div>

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

<div>

<h3 style="margin:0; font-size: 1.4rem;"><%= fullName %></h3>

</div>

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

<form>

<label for="device">Device Category</label>

<select id="device" required>

<option value="">Choose your gadget</option>

<option value="mobile">Smartphone</option>

<option value="laptop">Laptop / PC</option>

<option value="tablet">Tablet / iPad</option>

</select>



<label>Model Details</label>

<input list="models" placeholder="Start typing model name...">

<datalist id="models">

<option value="iPhone 15 Pro"></option><option value="MacBook Air M2"></option>

<option value="Samsung S24 Ultra"></option><option value="Dell XPS 13"></option>

</datalist>



<label>Problem Description</label>

<input type="text" placeholder="Explain the issue..." required>



<label>Upload Photo</label>

<input type="file" required style="padding: 10px; background: transparent; border: 1px dashed #ccc; box-shadow: none;">



<label>Pickup Address</label>

<input type="text" value="<%= address %>" required>



<div style="display: flex; gap: 15px;">

<div style="flex: 1;">

<label>Preferred Date</label>

<input type="date" style="width: 100%;" required>

</div>

<div style="flex: 1;">

<label>Preferred Time</label>

<input type="time" style="width: 100%;" required>

</div>

</div>



<label>Payment Method</label>

<div class="radio-group">

<label style="margin:0"><input type="radio" name="p" value="u" required> UPI</label>

<label style="margin:0"><input type="radio" name="p" value="c"> COD</label>

</div>



<button type="submit">Complete Booking</button>

</form>

</section>



<section id="history" class="section" style="text-align:center">

<h2>Order History</h2>

<p style="opacity: 0.6;">Your journey with us starts here!</p>

</section>



<section id="contact" class="section">

<h2>Get in Touch</h2>

<p>We are available 24/7 for emergency repairs.</p>

<div style="background: #eef2f3; padding: 20px; border-radius: 12px;">

<strong>📧 gadgetmedic91@gmail.com</strong>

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