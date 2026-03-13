<!DOCTYPE html>
<html>

<head>

<title>Waste Calculator</title>

<style>

body{
font-family:Arial;
background:#f4f7f6;
text-align:center;
}

.container{
width:400px;
margin:100px auto;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 4px 10px rgba(0,0,0,0.1);
}

input,select{
width:100%;
padding:10px;
margin:10px 0;
}

button{
background:#2e7d32;
color:white;
border:none;
padding:10px;
width:100%;
font-size:16px;
cursor:pointer;
}

.result{
margin-top:20px;
font-size:18px;
color:#2e7d32;
}

</style>

</head>

<body>

<div class="container">

<h2>Waste to Fertilizer Calculator</h2>

<select id="type">
<option>Vegetable Waste</option>
<option>Crop Residue</option>
<option>Dry Leaves</option>
<option>Food Waste</option>
</select>

<input type="number" id="quantity" placeholder="Enter Waste Quantity (kg)">

<select id="moisture">
<option>Low</option>
<option>Medium</option>
<option>High</option>
</select>

<button onclick="calculate()">Calculate</button>

<div class="result" id="result"></div>

</div>

<script>

function calculate(){

var quantity=document.getElementById("quantity").value;

if(quantity==""){
alert("Enter quantity");
return;
}

var fertilizer=quantity*0.4;

var hours;

if(quantity<=5)
hours=2;
else if(quantity<=10)
hours=4;
else if(quantity<=20)
hours=6;
else
hours=8;

document.getElementById("result").innerHTML=
"Estimated Fertilizer: "+fertilizer+" kg <br>"+
"Conversion Time: "+hours+" hours";

}

</script>

</body>

</html>