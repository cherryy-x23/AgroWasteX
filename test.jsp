<%@ include file="db.jsp" %>

<%
if(con!=null){
out.println("Oracle Database Connected Successfully");
}
else{
out.println("Connection Failed");
}
%>