<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Live Tracking | GadgetMedic</title>
    
    <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css"/>
    <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>

    <style>
        :root {
            --primary: #00f2fe;
            --secondary: #4facfe;
            --dark: #1e272e;
        }
        body {
            font-family: 'Inter', system-ui, sans-serif;
            margin: 0;
            padding: 0;
            background: #f5f7fa;
            color: var(--dark);
            display: flex;
            flex-direction: column;
            height: 100vh; /* Full screen height */
        }
        header {
            background: rgba(30, 39, 46, 0.95);
            padding: 20px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            z-index: 1000;
        }
        header h2 { margin: 0; font-size: 1.5rem; }
        .btn-back {
            background: var(--secondary);
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn-back:hover { background: var(--primary); }
        
        #info-panel {
            background: white;
            padding: 15px 20px;
            border-bottom: 2px solid #dfe4ea;
            text-align: center;
            font-size: 1.1rem;
            font-weight: 600;
            color: #2f3542;
        }
        #route-details { color: #0984e3; font-weight: bold; margin-top: 5px;}
        
        /* Map takes up the remaining screen space */
        #map {
            flex-grow: 1; 
            width: 100%;
            z-index: 1;
        }
    </style>
</head>
<body>

    <header>
        <h2>📍 Live Delivery Tracking</h2>
        <a href="javascript:history.back()" class="btn-back">⬅ Return to Dashboard</a>
    </header>

    <div id="info-panel">
        <div>Tracking Device En Route</div>
        <div id="route-details">Initializing GPS tracking...</div>
    </div>

    <div id="map"></div>

    <script>
        // Generating a standard demo route in Navi Mumbai
        const randomOffset1 = (Math.random() * 0.02) - 0.01;
        const randomOffset2 = (Math.random() * 0.02) - 0.01;
        const cLat = 19.0190 + randomOffset1;
        const cLng = 73.0180 + randomOffset2;
        const sLat = 19.0330 + randomOffset2;
        const sLng = 73.0170 + randomOffset1;

        // Map Icons
        const homeIcon = new L.Icon({ iconUrl: 'https://raw.githubusercontent.com/pointhi/leaflet-color-markers/master/img/marker-icon-2x-green.png', shadowUrl: 'https://cdnjs.cloudflare.com/ajax/libs/leaflet/0.7.7/images/marker-shadow.png', iconSize: [25, 41], iconAnchor: [12, 41], popupAnchor: [1, -34] });
        const shopIcon = new L.Icon({ iconUrl: 'https://raw.githubusercontent.com/pointhi/leaflet-color-markers/master/img/marker-icon-2x-blue.png', shadowUrl: 'https://cdnjs.cloudflare.com/ajax/libs/leaflet/0.7.7/images/marker-shadow.png', iconSize: [25, 41], iconAnchor: [12, 41], popupAnchor: [1, -34] });

        // Initialize Map immediately
        const map = L.map('map').setView([cLat, cLng], 14);
        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            attribution: '© OpenStreetMap'
        }).addTo(map);

        L.marker([cLat, cLng], {icon: homeIcon}).addTo(map).bindPopup("Customer Pickup").openPopup();
        L.marker([sLat, sLng], {icon: shopIcon}).addTo(map).bindPopup("Destination");

        // Fetch Route via OpenRouteService API
        fetch("https://api.openrouteservice.org/v2/directions/driving-car/geojson", {
            method: "POST",
            headers: {
                "Authorization": "eyJvcmciOiI1YjNjZTM1OTc4NTExMTAwMDFjZjYyNDgiLCJpZCI6IjAwZWM1YWQwOWMwMTQ0ODZiMDVlMDY2MzE2MmNhY2I1IiwiaCI6Im11cm11cjY0In0=",
                "Content-Type": "application/json"
            },
            body: JSON.stringify({ coordinates: [[cLng, cLat], [sLng, sLat]] })
        })
        .then(res => {
            if(!res.ok) throw new Error("API Limit Reached");
            return res.json();
        })
        .then(data => {
            let coords = data.features[0].geometry.coordinates;
            let latlngs = coords.map(c => [c[1], c[0]]);
            L.polyline(latlngs, {color:'#0984e3', weight: 6, opacity: 0.8}).addTo(map);

            let distance = (data.features[0].properties.summary.distance / 1000).toFixed(2);
            let time = (data.features[0].properties.summary.duration / 60).toFixed(0);
            
            document.getElementById('route-details').innerHTML = "⏱️ Est. Arrival: " + time + " mins (" + distance + " km away)";
            
            // Adjust zoom to fit the whole route
            map.fitBounds(L.polyline(latlngs).getBounds(), {padding: [50, 50]});
        })
        .catch(err => {
            console.error(err);
            document.getElementById('route-details').innerHTML = "⚠️ Live routing unavailable at this moment.";
        });
    </script>
</body>
</html>