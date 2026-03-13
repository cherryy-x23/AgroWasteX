<%@ include file="db.jsp" %>

<%
// make sure user is logged in
String email = (String)session.getAttribute("user");
if(email == null) {
    response.sendRedirect("login.jsp");
    return;
}

// use PreparedStatement to avoid SQL injection
PreparedStatement ps = con.prepareStatement(
    "SELECT quantity, fertilizer FROM waste WHERE user_email = ?"
);
ps.setString(1, email);
ResultSet rs = ps.executeQuery();

StringBuilder quantities = new StringBuilder();
StringBuilder fertilizers = new StringBuilder();
StringBuilder labels = new StringBuilder();

int i = 1;
while (rs.next()) {
    quantities.append(rs.getInt("quantity")).append(",");
    fertilizers.append(rs.getInt("fertilizer")).append(",");
    labels.append("'Entry ").append(i).append("',");
    i++;
}

boolean hasData = (i > 1); // true if at least one row fetched

// remove trailing commas if any
if (quantities.length() > 0) quantities.setLength(quantities.length() - 1);
if (fertilizers.length() > 0) fertilizers.setLength(fertilizers.length() - 1);
if (labels.length() > 0) labels.setLength(labels.length() - 1);

// convert back to strings for output
String quantitiesStr = quantities.toString();
String fertilizersStr = fertilizers.toString();
String labelsStr = labels.toString();
%>

<!DOCTYPE html>
<html>

<head>

<title>Waste Conversion Analytics</title>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>

body{
font-family:Arial;
text-align:center;
background:#f4f7f6;
}

canvas{
width:70% !important;
height:400px !important;
margin:auto;
}

</style>

</head>

<body>

<h2>Your Waste Conversion Analytics</h2>

<% if (!hasData) { %>
    <p>No waste records found. Please submit some waste entries first.</p>
<% } else { %>
    <canvas id="wasteChart"></canvas>

    <script>
    var ctx = document.getElementById('wasteChart');

    new Chart(ctx, {

type: 'bar',

data: {

labels: [<%= labelsStr %>],

datasets: [

{
label: 'Waste Quantity (KG)',
data: [<%= quantitiesStr %>],
backgroundColor: '#4CAF50'
},

{
label: 'Fertilizer Produced (KG)',
data: [<%= fertilizersStr %>],
backgroundColor: '#2e7d32'
}

]

}

});

</script>
<% } %>

</body>

</html>