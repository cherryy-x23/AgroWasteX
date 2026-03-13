<%@ include file="db.jsp" %>

<%
try{

String type = request.getParameter("type");
int quantity = Integer.parseInt(request.getParameter("quantity"));
String moisture = request.getParameter("moisture");

String email = (String)session.getAttribute("user");

int fertilizer = quantity * 40 / 100;

/* Dynamic conversion time */

int hours;

if(quantity <= 5)
hours = 2;
else if(quantity <= 10)
hours = 4;
else if(quantity <= 20)
hours = 6;
else
hours = 8;

PreparedStatement ps = con.prepareStatement(
"insert into waste(wasteType,quantity,moisture,fertilizer,hours,user_email) values(?,?,?,?,?,?)"
);

ps.setString(1,type);
ps.setInt(2,quantity);
ps.setString(3,moisture);
ps.setInt(4,fertilizer);
ps.setInt(5,hours);
ps.setString(6,email);

ps.executeUpdate();

response.sendRedirect("result.jsp");

}
catch(Exception e){
out.println("Error: "+e);
}
%>