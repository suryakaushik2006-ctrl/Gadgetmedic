<%@ page language="java" contentType="text/html; charset=UTF-8"pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<title>Employee Table</title>
<style>
table, th, td {
	border: 1px solid black;
	border-collapse: collapse;
	padding: 5px;
}
table {
	border-spacing: 30px;
	width: 50%;
}
th {
	background-color: #f2f2f2;
}
</style>
</head>
<body>
	<br>
	<table>
		<caption>Employee</caption>
		<tr>
			<th>Name</th>
			<th>ID</th>
			<th>Salary</th>
			<th>Department</th>
		</tr>
		<%
            String url = "jdbc:postgresql://localhost:5433/JDBC";
            String username = "postgres";
            String password = "admin123"; 
            Connection connection = null;
            Statement statement = null;
            ResultSet resultset = null;
            try 
            {
        out.println("");
                Class.forName("org.postgresql.Driver");
                connection = DriverManager.getConnection(url, username, password);
                statement = connection.createStatement();
                String sql = "select * from Employee";
                resultset = statement.executeQuery(sql);
                while (resultset.next()) {
        %>
		<tr>
			<td><%= resultset.getString(1) %></td>
			<td><%= resultset.getInt(2) %></td>
			<td><%= resultset.getInt(3) %></td>
			<td><%= resultset.getString(4) %></td>
		</tr>
		<%
                } 
            } catch (Exception e) {
                out.println("<tr><td colspan='4' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
                e.printStackTrace(); 
            } finally {
                if (resultset != null) try {
                	resultset.close(); 
                	} catch (SQLException e) {		
                	}
                if (statement != null) try {
                	statement.close(); } 
                catch (SQLException e) {}
                if (connection != null) try { connection.close(); } catch (SQLException e) {}
            }
        %>
	</table>
</body>
</html>