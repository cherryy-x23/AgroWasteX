<%@ include file="db.jsp" %>

<!DOCTYPE html>
<html>
<head>

<title>Results</title>
<link rel="stylesheet" href="css/style.css">

</head>

<body>

<h2>Fertilizer Production Results</h2>

<table>

<tr>
<th>Waste</th>
<th>Quantity</th>
<th>Fertilizer</th>
<th>Days</th>
</tr>

<%

Statement st=con.createStatement();
ResultSet rs=st.executeQuery("select * from waste");

while(rs.next()){

%>

<tr>

<td><%=rs.getString("wasteType")%></td>
<td><%=rs.getInt("quantity")%> KG</td>
<td><%=rs.getInt("fertilizer")%> KG</td>
<td><%=rs.getInt("hours")%> Hours</td>

</tr>

<%
}
%>

</table>

</body>
</html>