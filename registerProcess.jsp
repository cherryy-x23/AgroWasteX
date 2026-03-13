<%@ include file="db.jsp" %>

<%
String name=request.getParameter("name");
String email=request.getParameter("email");
String password=request.getParameter("password");

PreparedStatement ps=con.prepareStatement(
"insert into users(id,name,email,password) values(users_seq.nextval,?,?,?)"
);

ps.setString(1,name);
ps.setString(2,email);
ps.setString(3,password);

ps.executeUpdate();

response.sendRedirect("login.jsp");
%>