<%@page import="com.xlx.commonn.user.bean.IAppUserBean"%>
<%@page import="com.xlx.common.memdb.MemoryDBManager"%>
<%
String lInputTable = request.getParameter("selTableName");
String lMessage = "";
if (lInputTable != null) {
    MemoryDBManager.getInstance().reloadTableDistributed(lInputTable);
    lMessage = lInputTable + " reloaded.";
}
String[] lTables = MemoryDBManager.getInstance().getAllTables();
%>
<html>
<body>
<form id=frmMain method=post action=reload.jsp>
<select id=selTableName name=selTableName>
<%
for (String lTable : lTables) {
%>
<option value="<%=lTable%>" <%=lTable.equals(lInputTable)?"selected":"" %>><%=lTable%></option>
<%
}
%>
</select>
<br>
<input type=submit value="Reload" />
<br>
<%=lMessage %>
</form>
</body>
</html>