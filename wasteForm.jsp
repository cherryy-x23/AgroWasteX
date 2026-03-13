<!DOCTYPE html>
<html>
<head>

<title>Add Waste</title>
<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="form-container">

<h2>Add Agricultural Waste</h2>

<form action="processWaste.jsp" method="post">

<select name="type">

<option>Vegetable Waste</option>
<option>Crop Residue</option>
<option>Dry Leaves</option>
<option>Fruit Waste</option>

</select>

<input type="number" name="quantity" placeholder="Quantity (KG)">

<select name="moisture">

<option>Low</option>
<option>Medium</option>
<option>High</option>

</select>

<button type="submit">Convert</button>

</form>

</div>

</body>
</html>