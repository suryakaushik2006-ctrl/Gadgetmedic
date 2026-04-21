<%@page import="java.util.HashMap"%>
<%@include file="common.jsp"%>
<%
String[] lKeys = new String[]{APPFOLDER, CONFIGFOLDER, JAVAFOLDER, JSPFOLDER, SEARCHFORMMODAL, MAINLISTTEMPLATE, MAINFORMMODAL, MAINFORMINLINE, CHILDFORMMODAL, CHILDLISTTEMPLATE, CHILDFORMINLINE};
String lMessage = null;
if (request.getParameter("flagSave") != null) {
	HashMap<String, String> lConfig = (HashMap<String,String>)application.getAttribute(CASECONFIG);
	if (lConfig == null) {
		lConfig = new HashMap<String, String>();
		application.setAttribute(CASECONFIG, lConfig);
	}
	for (String lKey : lKeys) {
		String lValue = request.getParameter(lKey);
		if ((lValue != null) && (lValue.trim().length() == 0))
			lValue = null;
		lConfig.put(lKey, lValue);
	}
	lMessage = "Updated Successfully ...";
}
%>
<html>
<head>
<script>
function initialize() {
<%
if (lMessage != null)
{
%>	location.href="index.jsp";
<%
}
%>
}
</script>
</head>
<body onload=javascript:initialize()>

<form method=get action=settings.jsp>
<table border=0 cellspacing=0>
<%
HashMap<String, String> lConfig = (HashMap<String,String>)application.getAttribute(CASECONFIG);
for (String lKey : lKeys) {
	String lValue=lConfig==null?null:lConfig.get(lKey);
	if (lValue == null) lValue = "";
%>
<tr><td><%=lKey%></td><td><input type=text id="<%=lKey%>" name="<%=lKey%>" value="<%=lValue%>" /></td></tr>
<%
}
%>
<tr><td><input type=submit value=Save></td><td><a href="index.jsp">Back</a></td></tr>
</table>
<input type=hidden id=flagSave name=flagSave value="Y" />
</form>
</body>
</html>