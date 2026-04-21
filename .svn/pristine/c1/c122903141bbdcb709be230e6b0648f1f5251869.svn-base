<%@ page import="com.xlx.common.utilities.*,java.sql.*,javax.servlet.http.HttpServletRequest,javax.servlet.http.HttpServletResponse,java.util.zip.*,java.io.*"%>
<html>
<%!

	class Writer2Stream extends OutputStream {

		Writer out;

		Writer2Stream(Writer w) {
			super();
			out = w;
		}

		public void write(int i) throws IOException {
			out.write(i);
		}

		public void write(byte[] b) throws IOException {
			for (int i = 0; i < b.length; i++) {
				int n = b[i];
				//Convert byte to ubyte
				n = ((n >>> 4) & 0xF) * 16 + (n & 0xF);
				out.write(n);
			}
		}

		public void write(byte[] b, int off, int len) throws IOException {
			for (int i = off; i < off + len; i++) {
				int n = b[i];
				n = ((n >>> 4) & 0xF) * 16 + (n & 0xF);
				out.write(n);
			}
		}
	} 

private void exportSchema(Connection pConnection,String pTableName, StringBuilder pContents) throws SQLException {
	ResultSet lColumnsResultSet = null;
	ResultSet lPkResultSet = null;
	try {
		pContents.append("CREATE TABLE ").append(pTableName).append("(\n");
		lColumnsResultSet = pConnection.getMetaData().getColumns(null, null, pTableName, null);
		String lSpace = " ";
		boolean lNotFirst = false;
		while (lColumnsResultSet.next()) {
			String lColumnName = lColumnsResultSet.getString("COLUMN_NAME");
			String lDatatype = lColumnsResultSet.getString("TYPE_NAME");
			String lColumnsize = lColumnsResultSet.getString("COLUMN_SIZE");
			String lDecimaldigits = lColumnsResultSet.getString("DECIMAL_DIGITS");
			String lIsNullable = lColumnsResultSet.getString("IS_NULLABLE");
			if (lNotFirst)
				pContents.append(",");
			else
				lNotFirst = true;
			pContents.append(lColumnName).append(lSpace).append(lDatatype).append(lSpace);
			if ("varchar".equals(lDatatype))
				pContents.append("(").append(lColumnsize).append(") ");
			else if ("decimal".equals(lDatatype))
				pContents.append("(").append(lColumnsize).append(",").append(lDecimaldigits).append(") ");
			pContents.append("YES".equals(lIsNullable)?"NULL":"NOT NULL").append("\n");
		}
		// primary key
		lPkResultSet = pConnection.getMetaData().getPrimaryKeys(null, null, pTableName);
		boolean lFirst = true;
		while (lPkResultSet.next()) {
			String lKeyName = lPkResultSet.getString("PK_NAME");
			String lColumnName = lPkResultSet.getString("COLUMN_NAME");
			String lSeq = lPkResultSet.getString("KEY_SEQ");
			if (lFirst) {
				pContents.append(",CONSTRAINT ").append(lKeyName).append(" PRIMARY KEY (").append(lColumnName);
				lFirst = false;
			} else {
				pContents.append(",").append(lColumnName);
			}
		}
		if (!lFirst)
			pContents.append(")\n");
		pContents.append(");\n\n");
	} finally {
		if (lColumnsResultSet != null)
			lColumnsResultSet.close();
		if (lPkResultSet != null)
			lPkResultSet.close();
	}
}

private int exportTable(Connection pConnection,String pTableName, String pWhereClause, StringBuilder pContents) throws SQLException
{
    String lStrQuery = "SELECT * FROM " + pTableName;
    if ((lStrQuery != null) && (lStrQuery.trim().length() > 0))
    	lStrQuery = lStrQuery + " " + pWhereClause;
	ResultSet lResultSet = null ;
	Statement lStatement = null;
	int lRowCount = 0;
	try
	{
	    DBHelper lDBHelper = DBHelper.getInstance();
	    lStatement = pConnection.createStatement();
	    lResultSet = lStatement.executeQuery(lStrQuery);
	    ResultSetMetaData lResultSetMetaData = lResultSet.getMetaData();
		int lColCnt = lResultSetMetaData.getColumnCount() ;
		/*System.out.println(lColCnt);
		for (int lPtr=1;lPtr<=lColCnt;lPtr++)
		{
		    pContents.append(lResultSetMetaData.getColumnName(lPtr) + " " + lResultSetMetaData.getColumnType(lPtr) + " " + lResultSetMetaData.getColumnClassName(lPtr) + " " + lResultSetMetaData.getColumnTypeName(lPtr) + "\n");
		}*/
		while(lResultSet.next())
		{
		    pContents.append("INSERT INTO ").append(pTableName).append(" VALUES(");
		    for (int lPtr=1;lPtr<=lColCnt;lPtr++)
		    {
		        Object lValue = lResultSet.getObject(lPtr);
		        if (lPtr > 1) pContents.append(",");
		        if (lValue == null)
		            pContents.append("null");
		        else if (lValue instanceof String)
			        pContents.append(lDBHelper.formatString((String)lValue));
		        else if (lValue instanceof Timestamp)
			        pContents.append(lDBHelper.formatDate((Timestamp)lValue));
		        else
		            pContents.append(lValue.toString());
		    }
		    pContents.append(");\r\n");
		    lRowCount++;
		}
	}
	finally
	{
	    if (lResultSet != null) lResultSet.close();
	    if (lStatement != null) lStatement.close();
	}
    return lRowCount;
}
private String getAllTables(Connection pConnection)
{
    StringBuilder lTables = new StringBuilder();
    try
    {
    	ResultSet lResultSet = pConnection.getMetaData().getTables(null,null,null,new String[]{"TABLE"});
    	while (lResultSet.next())
    	{
    	    if (lTables.length()>0)
    	        lTables.append(",");
    	    lTables.append(lResultSet.getString("TABLE_NAME"));
    	}
    	return lTables.toString();
    }
    catch (Exception lException)
    {
        lException.printStackTrace();
        return "";
    }
}
%>
<%
Connection lConnection = null;
DBHelper lDBHelper = DBHelper.getInstance();
String lTableList = request.getParameter("tn");
if (lTableList != null)
	lTableList = new String(javax.xml.bind.DatatypeConverter.parseBase64Binary(lTableList));
String lWhereClause = request.getParameter("wc"); // for one table only
if (lWhereClause != null)
	lWhereClause = new String(javax.xml.bind.DatatypeConverter.parseBase64Binary(lWhereClause));
boolean lDownload = "Y".equals(request.getParameter("DNLD"));
boolean lAll = "Y".equals(request.getParameter("ALL"));
boolean lSchema = "Y".equals(request.getParameter("SCHEMA"));
StringBuilder lExportContent = new StringBuilder();
String lMessage = "";
try
{
	lConnection = lDBHelper.getConnection();
	if (lAll)
	    lTableList = getAllTables(lConnection);
	if (CommonUtilities.hasValue(lTableList))
	{
		String[] lTableNames = CommonUtilities.splitString(lTableList,",");
		if (lDownload)
		{
		    String lFilename = (lSchema?"TableSchema_":"TableData_")+FormatHelper.getDisplay("yyyyMMdd_HHmm", new java.util.Date(System.currentTimeMillis()))+".txt";
			response.setContentType("application/zip");
			response.setHeader("Content-Disposition", "attachment;filename=\""+lFilename+"\"");
			out.clearBuffer();
			for (int lPtr=0;lPtr<lTableNames.length;lPtr++)
			{
				String lTableName = lTableNames[lPtr];
				lExportContent = new StringBuilder();
				if (lSchema) {
					exportSchema(lConnection, lTableName, lExportContent);
				} else {
					int lRowCount = exportTable(lConnection, lTableName, lWhereClause, lExportContent);
				}
				out.write(lExportContent.toString());
			}
			out.close();
			/*ZipOutputStream zipout = new ZipOutputStream(new Writer2Stream(out));
			zipout.setLevel(1);

			for (int lPtr=0;lPtr<lTableNames.length;lPtr++)
			{
				String lTableName = lTableNames[lPtr];
				zipout.putNextEntry(new ZipEntry(lTableName+".txt"));
				lExportContent = new StringBuilder();
				int lRowCount = exportTable(lConnection, lTableName, lExportContent);
				zipout.write(lExportContent.toString().getBytes());
				zipout.closeEntry();
			}

			zipout.finish();*/
		}
		else
		{
			for (int lPtr=0;lPtr<lTableNames.length;lPtr++)
			{
				String lTableName = lTableNames[lPtr];
				if (lSchema) {
					exportSchema(lConnection, lTableName, lExportContent);
					lMessage += "<br>Schema " + lTableName;
				} else {
					int lRowCount = exportTable(lConnection, lTableName, lWhereClause, lExportContent);
					lMessage += "<br>Exported " + lTableName + ":" + lRowCount + " rows.";
				}
			}
		}
	}
}
catch (Exception lException)
{
    lException.printStackTrace();
    lMessage += "<br>"+lException.getMessage();
}
finally
{
    if (lConnection != null) lConnection.close();
}
%>
<head>
<script language=javascript>
function backup(pAll)
{
	if (pAll)
		document.frm1.ALL.value="Y";
	document.frm1.tn.value=window.btoa(document.frm1.tn.value);
	document.frm1.wc.value=window.btoa(document.frm1.wc.value);
	document.frm1.submit();
}
</script>
</head>
<body>
<form id=frm1 name=frm1 method=post action=ExpData.jsp>

Download as a File <input type=checkbox name=DNLD id=DNLD value=Y>

<br>
Export Schema <input type=checkbox name=SCHEMA id=SCHEMA value=Y>

<br>
Table : <input type=text id=tn name=tn value="<%=lTableList==null?"":lTableList%>"></input>
Where clause (including keywoard 'WHERE') : <input type=text id=wc name=wc value="<%=lWhereClause==null?"":lWhereClause%>"></input>
<input type=hidden name=ALL id=ALL value=N>
<input type=button value="Export Table Data/Schema"  onClick=javascript:backup(false)></input>

<br>
<input type=button value="Export All Tables Data/Schema" onClick=javascript:backup(true)>

<br>
<textarea rows=10 cols=80>
<%=lExportContent.toString()%>
</textarea>
</form>
<%=lMessage%>

</body>
</html>