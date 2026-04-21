<%@page import="org.slf4j.LoggerFactory"%>
<%@page import="org.slf4j.Logger"%>
<%@ page import="com.xlx.common.utilities.*,java.sql.*,javax.servlet.http.HttpServletRequest,javax.servlet.http.HttpServletResponse"%>
<%!
static Logger logger = LoggerFactory.getLogger(DBHelper.class);
%>
<%
	ResultSet lResultSet = null ;
	Statement lStatement = null;
	Connection lConnection = null;
try
{
	String lStrQuery = null ;
	ResultSetMetaData lResultSetMetaData ;
	lConnection = DBHelper.getInstance().getConnection();
	lStatement = lConnection.createStatement();
	if(request.getParameter("s")!=null)
	{
		lStrQuery = request.getParameter("s");
		lStrQuery = new String(javax.xml.bind.DatatypeConverter.parseBase64Binary(lStrQuery));
		String lMode = request.getParameter("m");
		logger.info("GetDataFromDB; Mode: " + lMode + "; Sql: " + lStrQuery);
		lConnection.setAutoCommit(false);
		try 
		{
			if ("Q".equals(lMode))
				lResultSet = lStatement.executeQuery(lStrQuery);
			else if("U".equals(lMode))
			{
				String[] lSqls=CommonUtilities.splitString(lStrQuery,";");
				int lCount=0;
				for (int lPtr=0;lPtr<lSqls.length;lPtr++)
				{
					if (lSqls[lPtr].trim().length() > 0)
					{
						lStatement.executeUpdate(lSqls[lPtr]);
						lCount++;
					}
				}
				out.println("Executed " + lCount + " statements.");
			}
			else if("F".equals(lMode))
			{
				String lContents=CommonUtilities.readFile(lStrQuery);
				String[] lSqls = null;
				if (lContents != null)
					lSqls = CommonUtilities.splitString(lContents,";");
				int lCount=0;
				for (int lPtr=0;(lSqls!=null)&&(lPtr<lSqls.length);lPtr++)
				{
					if (lSqls[lPtr].trim().length() > 0)
					{
						lStatement.executeUpdate(lSqls[lPtr]);
						lCount++;
					}
				}
				out.println("Executed " + lCount + " statements.");
			}
			lConnection.commit();
		}
		catch(SQLException _ex)
		{
			lConnection.rollback();
			out.println(_ex.getMessage());
		}
	}
%>
<HTML>
<head>
<script>
function submitForm() {
	var lTxt=document.getElementById("txtQuery").value;
	document.form1.s.value=window.btoa(lTxt);
	document.form1.submit();
}
</script>
</head>
<BODY>
<table border="0" width="100%">
<tr>
<td width="90%">
<TEXTAREA TYPE="TEXTAREA" ID="txtQuery" NAME="txtQuery" style="WIDTH: 100%; HEIGHT: 150px"><%=lStrQuery%></TEXTAREA>
</td>
<td valign="bottom">
<FORM NAME="form1" id="form1" method="POST" action="./GetDataFromDB.jsp">
<input type="hidden" id="s" name="s">
<select id="m" name="m">
<option value="Q">Query</option>
<option value="U">Update</option>
<option value="F">File</option>
</select>
<INPUT TYPE="button" VALUE="Get Data" onClick="javascript:submitForm()">
</FORM>
</td>
</tr>
</table>
<Table border="1" >
<%
if (lResultSet!=null)
{
	lResultSetMetaData = lResultSet.getMetaData();
	int lColCnt = lResultSetMetaData.getColumnCount() ;
	int lCount = 1 ;
	%> 
<TR>
		<%for (lCount=1 ; lCount <= lColCnt ; lCount++)
		{
		//System.out.println(lResultSetMetaData.getColumnName(lCount));
		%>
<td><%=lResultSetMetaData.getColumnName(lCount)%></td>
		<%
		}%>
</TR>
	<%
	while(lResultSet.next())
	{%><TR><%
for (lCount=1 ; lCount <= lColCnt ; lCount++){
			//System.out.println(lResultSet.getString(lCount));
%><TD><%=lResultSet.getString(lCount)%></TD><%
		}%></TR><%}
}
%>

</Table>
</HTML>
<%
}
finally
{
	if (lResultSet != null) lResultSet.close();
	if (lStatement != null) lStatement.close();
	if (lConnection != null) lConnection.close();
}
%>