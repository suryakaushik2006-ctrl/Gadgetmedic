<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome to Gadgetmedic</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #1e90ff; 
            display: flex;             
            justify-content: center;
            align-items: center;
            min-height: 100vh;         
            margin: 0;
        }
        .container {
            background-color: #ffffff;
            width: 350px;              
            padding: 40px;
            border-radius: 10px;       
            box-shadow: 0 4px 15px rgba(0,0,0,0.2); 
            text-align: center;        
        }
        h1 {
            color: #333;
            font-size: 26px;
            margin-bottom: 5px;
        }
        h3 {
            color: #555;
            margin-bottom: 15px;
            font-weight: normal;
        }
        input[type="text"], 
        input[type="password"] {
            width: 100%;               
            padding: 12px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;    
        }
        /* Primary Button (Login) */
        .btn-login {
            background-color: #1e90ff; 
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            width: 100%;
            margin-top: 10px;
        }
        .btn-login:hover {
            background-color: #0073e6; 
        }

        /* Divider */
        .divider {
            margin: 20px 0;
            color: #888;
            font-weight: bold;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .divider::before, .divider::after {
            content: "";
            flex: 1;
            border-bottom: 1px solid #ddd;
            margin: 0 10px;
        }

        /* Secondary Buttons (Sign Up Links) */
        .btn-link {
            display: block;
            width: 100%;
            padding: 10px 0;
            margin: 8px 0;
            text-decoration: none;
            color: #555;
            border: 1px solid #ccc;
            border-radius: 5px;
            background-color: #f9f9f9;
            box-sizing: border-box; /* Keeps width consistent */
            transition: 0.3s;
        }
        .btn-link:hover {
            background-color: #eee;
            border-color: #999;
            color: #000;
        }
    </style>
</head>
<body>

    <div class="container"> 
        <h1>Welcome To Gadgetmedic</h1>
        
        <h3>Sign In</h3>
        <form action="Dashboard.html">
            <input type="text" placeholder="Username" required>
            <input type="password" placeholder="Password" required>
            <button type="submit" class="btn-login">Login</button>
        </form>

        <div class="divider">OR</div>

        <h3>Create New Account</h3>
        
        <a href="Customer.html" class="btn-link">Sign Up as Customer</a>
        <a href="Service.html" class="btn-link">Sign Up as Service Center</a>
        <a href="Delivery.html" class="btn-link">Sign Up as Delivery Service</a>
        
    </div>

</body>
</html>