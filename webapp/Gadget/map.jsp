<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page isELIgnored="true" %>

<!DOCTYPE html>
<html>
<head>
<title>Nearest Service Center</title>

<link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css"/>
<script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>

<style>
body {
  font-family: Arial, sans-serif;
  background: linear-gradient(to right, #667eea, #764ba2);
  color: white;
  text-align: center;
}

.container {
  width: 70%;
  margin: auto;
}

#map {
  height: 300px;
  width: 100%;
  border-radius: 12px;
  margin-top: 10px;
}

#result {
  margin-top: 15px;
  padding: 12px;
  background: white;
  color: black;
  border-radius: 10px;
  font-size: 18px;
  box-shadow: 0 4px 10px rgba(0,0,0,0.3);
}
</style>

<script>

let map;

// 🔹 Hardcoded centers
const serviceCenters = [
  { name: "Samsung Nerul", lat: 19.0330, lng: 73.0170 },
  { name: "Apple Vashi", lat: 19.0750, lng: 72.9980 },
  { name: "MI Belapur", lat: 19.0630, lng: 73.0020 },
  { name: "Dell Seawoods", lat: 19.0220, lng: 73.0160 },
  { name: "HP Kharghar", lat: 19.0470, lng: 73.0700 }
];

// ✅ Icons
const blueIcon = new L.Icon({
  iconUrl: 'https://maps.google.com/mapfiles/ms/icons/blue-dot.png',
  iconSize: [32,32],
  iconAnchor: [16,32]
});

const greenIcon = new L.Icon({
  iconUrl: 'https://maps.google.com/mapfiles/ms/icons/green-dot.png',
  iconSize: [32,32],
  iconAnchor: [16,32]
});

const redIcon = new L.Icon({
  iconUrl: 'https://maps.google.com/mapfiles/ms/icons/red-dot.png',
  iconSize: [32,32],
  iconAnchor: [16,32]
});

// 🚀 Init map
function initMap(){

map = L.map('map').setView([19.03,73.02], 13);

L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png').addTo(map);

// 🔥 LIVE accurate GPS (fix reload issue)
navigator.geolocation.watchPosition(function(pos){

let userLat = pos.coords.latitude;
let userLng = pos.coords.longitude;

// Clear markers & routes (keep tiles)
map.eachLayer(function(layer){
  if(layer instanceof L.Marker || layer instanceof L.Polyline){
    map.removeLayer(layer);
  }
});

// Center map
map.setView([userLat, userLng], 14);

// 🟢 YOU
L.marker([userLat,userLng], {icon: greenIcon})
.addTo(map)
.bindPopup("You are here")
.openPopup();

// Show centers
showCenters(userLat, userLng);

},
function(){
alert("Please allow location access");
},
{
enableHighAccuracy: true,
maximumAge: 0,
timeout: 10000
});

}

// 🔹 Show centers
function showCenters(userLat, userLng){

for(let i=0;i<serviceCenters.length;i++){
let c = serviceCenters[i];

L.marker([c.lat, c.lng], {icon: blueIcon})
.addTo(map)
.bindPopup(c.name);
}

findNearest(userLat,userLng);

}

// 🔥 Find nearest
function findNearest(userLat,userLng){

let promises = [];

for(let i=0;i<serviceCenters.length;i++){

let c = serviceCenters[i];

let req = fetch("https://api.openrouteservice.org/v2/directions/driving-car/geojson", {
method: "POST",
headers: {
"Authorization": "eyJvcmciOiI1YjNjZTM1OTc4NTExMTAwMDFjZjYyNDgiLCJpZCI6IjAwZWM1YWQwOWMwMTQ0ODZiMDVlMDY2MzE2MmNhY2I1IiwiaCI6Im11cm11cjY0In0=",
"Content-Type": "application/json"
},
body: JSON.stringify({
coordinates: [
[userLng,userLat],
[c.lng,c.lat]
]
})
})
.then(res => res.json())
.then(data => {

return {
name: c.name,
lat: c.lat,
lng: c.lng,
time: data.features[0].properties.summary.duration,
distance: data.features[0].properties.summary.distance,
geometry: data.features[0].geometry
};

});

promises.push(req);
}

Promise.all(promises).then(results => {

let best = results[0];

for(let i=1;i<results.length;i++){
if(results[i].time < best.time){
best = results[i];
}
}

// Convert
let minutes = (best.time/60).toFixed(1);
let km = (best.distance/1000).toFixed(2);

// Show result
document.getElementById("result").innerHTML =
"<b>Nearest Center:</b> " + best.name + "<br>" +
"Time: " + minutes + " mins<br>" +
"Distance: " + km + " km";

// 🔴 Nearest marker
L.marker([best.lat, best.lng], {icon: redIcon})
.addTo(map)
.bindPopup("Nearest: " + best.name)
.openPopup();

// Draw route
drawRoute(best.geometry);

});

}

// 🛣 Draw route (BLUE PATH)
function drawRoute(geometry){

let coords = geometry.coordinates;

let latlngs = [];

for(let i=0;i<coords.length;i++){
latlngs.push([coords[i][1], coords[i][0]]);
}

L.polyline(latlngs, {color:'blue', weight:5}).addTo(map);

}

</script>

</head>

<body onload="initMap()">

<div class="container">

<h2>Find Nearest Service Center</h2>

<div id="map"></div>

<div id="result"></div>

</div>

</body>
</html>