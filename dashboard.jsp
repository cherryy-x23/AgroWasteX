<!DOCTYPE html>
<html>
<head>

<title>Dashboard</title>
<link rel="stylesheet" href="css/style.css">

</head>

<body>
    <%@ include file="db.jsp" %>

<%
Statement st = con.createStatement();

ResultSet rs1 = st.executeQuery("SELECT SUM(quantity) FROM waste");
rs1.next();
int totalWaste = rs1.getInt(1);

ResultSet rs2 = st.executeQuery("SELECT SUM(fertilizer) FROM waste");
rs2.next();
int totalFertilizer = rs2.getInt(1);

ResultSet rs3 = st.executeQuery("SELECT COUNT(*) FROM users");
rs3.next();
int totalUsers = rs3.getInt(1);
%>

<header>

<h1>AgroWasteX Dashboard</h1>

<nav>
<a href="wasteForm.jsp">Add Waste</a>
<a href="result.jsp">Results</a>
<a href="logout.jsp">Logout</a>
<a href="wasteCalculator.jsp">Waste Calculator</a>
<a href="userGraph.jsp" >Track Waste Conversion</a>
<a href="conversionTrack.jsp" >
Track Fertilizer Conversion
</a>
</nav>

</header>

<section class="dashboard">

<div class="dashboard">

<div class="card">
<h3>Total Waste Processed</h3>
<p><%= totalWaste %> KG</p>
</div>

<div class="card">
<h3>Total Fertilizer Produced</h3>
<p><%= totalFertilizer %> KG</p>
</div>

<div class="card">
<h3>Total Users</h3>
<p><%= totalUsers %></p>
</div>

</div>

</section>

</body>
</html>