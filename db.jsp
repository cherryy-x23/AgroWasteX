<%@ page import="java.sql.*" %>

<%
Connection con = null;

try {

    // Load Oracle JDBC Driver
    Class.forName("oracle.jdbc.driver.OracleDriver");

    // Create Connection
    con = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:xe",
        "system",
        "freefireboy"
    );

}
catch(Exception e) {

    out.println("Database Connection Error: " + e);

}
%>