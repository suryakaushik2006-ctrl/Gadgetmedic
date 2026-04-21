<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Ensure user is logged in
    String sessionUser = (String) session.getAttribute("user");
    if (sessionUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Secure Payment | GadgetMedic</title>
    <style>
        :root {
            --primary: #00f2fe;
            --secondary: #4facfe;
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
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }

        .payment-card {
            background: var(--glass);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            border: 1px solid rgba(255, 255, 255, 0.4);
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            padding: 40px;
            max-width: 450px;
            width: 90%;
            animation: slideUp 0.5s ease-out;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h2 {
            margin-top: 0;
            font-size: 1.8rem;
            background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .qr-container {
            background: white;
            padding: 20px;
            border-radius: 16px;
            display: inline-block;
            margin: 20px 0;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            border: 2px solid #eee;
        }

        .qr-container img {
            display: block;
            width: 200px;
            height: 200px;
        }

        .instruction {
            color: #485460;
            font-size: 1rem;
            margin-bottom: 25px;
            line-height: 1.5;
        }

        button {
            background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%);
            color: white; border: none; padding: 16px; 
            border-radius: 12px; font-size: 1.1rem; font-weight: bold;
            cursor: pointer; width: 100%; transition: 0.3s;
            box-shadow: 0 4px 15px rgba(79, 172, 254, 0.4);
            margin-bottom: 15px;
        }
        
        button:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(79, 172, 254, 0.6); }

        .btn-secondary {
            background: #f1f2f6;
            color: #2f3542;
            box-shadow: none;
        }
        .btn-secondary:hover {
            background: #dfe4ea;
            box-shadow: none;
        }
    </style>
</head>
<body>

    <div class="payment-card">
        <h2>Secure UPI Payment</h2>
        <p class="instruction">Scan the QR code below using Google Pay, PhonePe, or Paytm to complete your booking.</p>
        
        <div class="qr-container">
            <img src="https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=GadgetMedicSecurePayment" alt="UPI QR Code">
        </div>

        <button onclick="location.href='map.jsp'">Payment Completed - Track Repair</button>
        <button class="btn-secondary" onclick="location.href='Customer_page.jsp#bookrepair'">← Go Back to Dashboard</button>
    </div>

</body>
</html>