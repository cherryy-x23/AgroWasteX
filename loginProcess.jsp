<%@ include file="db.jsp" %>

<%
String email = request.getParameter("email");
String password = request.getParameter("password");

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM users WHERE email=? AND password=?"
);

ps.setString(1,email);
ps.setString(2,password);

ResultSet rs = ps.executeQuery();

if(rs.next()){

    session.setAttribute("user", email);
    response.sendRedirect("dashboard.jsp");

}
else{

    out.println("<h3 style='color:red;text-align:center;'>Invalid Email or Password</h3>");

}
%>