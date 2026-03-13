<%
/* Destroy user session */
session.invalidate();

/* Redirect to home page */
response.sendRedirect("index.jsp");
%>