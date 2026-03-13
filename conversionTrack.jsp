<%@ include file="db.jsp" %>

<!DOCTYPE html>
<html>
<head>

<title>Conversion Tracking</title>

<link rel="stylesheet" href="css/style.css">

<style>

.progress-container{
width:70%;
margin:100px auto;
text-align:center;
}

.progress-bar{
width:100%;
background:#ddd;
border-radius:30px;
overflow:hidden;
}

.progress{
height:30px;
width:0%;
background:#4CAF50;
text-align:center;
color:white;
line-height:30px;
transition:width 1s;
}

.stage{
margin-top:20px;
font-size:20px;
font-weight:bold;
color:#2e7d32;
}

</style>

</head>

<body>

<div class="progress-container">

<h2>Waste Conversion Process</h2>

<div class="progress-bar">
<div class="progress" id="progressBar">0%</div>
</div>

<div class="stage" id="stageText">
Waste Collected
</div>

</div>

<script>

let progress = 0;

let stages = [
"Waste Collected",
"Decomposition Started",
"Microbial Activity",
"Compost Formation",
"Fertilizer Ready"
];

let bar = document.getElementById("progressBar");
let text = document.getElementById("stageText");

function updateProgress(){

progress += 25;

bar.style.width = progress + "%";
bar.innerHTML = progress + "%";

if(progress==25)
text.innerHTML = stages[1];

if(progress==50)
text.innerHTML = stages[2];

if(progress==75)
text.innerHTML = stages[3];

if(progress==100){
text.innerHTML = stages[4];
clearInterval(timer);
}

}

let timer = setInterval(updateProgress,3000);

</script>

</body>
</html>