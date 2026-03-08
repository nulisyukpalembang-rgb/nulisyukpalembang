<!DOCTYPE html>
<html>
<head>
<title>AlNhya811</title>
<style>
body{
margin:0;
background:black;
overflow:hidden;
color:#00ff00;
font-family:monospace;
display:flex;
justify-content:center;
align-items:center;
height:100vh;
flex-direction:column;
}

h1{
font-size:70px;
text-shadow:0 0 10px #00ff00,0 0 20px #00ff00,0 0 40px #00ff00;
animation:glow 1.5s infinite alternate;
}

p{
font-size:35px;
opacity:0.8;
}

@keyframes glow{
from{opacity:0.6;}
to{opacity:1;}
}

canvas{
position:fixed;
top:0;
left:0;
z-index:-1;
}
</style>
</head>

<body>

<h1>AlNhya811</h1>
<p>Abu Zayed</p>

<canvas id="matrix"></canvas>

<script>
var c = document.getElementById("matrix");
var ctx = c.getContext("2d");

c.height = window.innerHeight;
c.width = window.innerWidth;

var letters = "01";
letters = letters.split("");

var fontSize = 14;
var columns = c.width/fontSize;
var drops = [];

for(var x = 0; x < columns; x++)
drops[x] = 1;

function draw(){
ctx.fillStyle = "rgba(0,0,0,0.05)";
ctx.fillRect(0,0,c.width,c.height);

ctx.fillStyle = "#0F0";
ctx.font = fontSize + "px monospace";

for(var i = 0; i < drops.length; i++){
var text = letters[Math.floor(Math.random()*letters.length)];
ctx.fillText(text,i*fontSize,drops[i]*fontSize);

if(drops[i]*fontSize > c.height && Math.random() > 0.975)
drops[i] = 0;

drops[i]++;
}
}

setInterval(draw,33);
</script>

</body>
</html>
