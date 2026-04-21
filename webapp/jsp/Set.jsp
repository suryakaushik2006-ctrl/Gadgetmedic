<%@page import="com.xlx.commonn.user.bean.IAppUserBean"%>
<%@page import="com.xlx.commonn.ExecutionContext"%>
<%@page import="com.xlx.commonn.AuthenticationHandler"%>
<%@page import="org.apache.commons.lang.StringUtils"%>
<%
String lDomain = request.getParameter("domain");
if (lDomain==null) lDomain="";
String lLoginId = request.getParameter("loginid");
if (lLoginId == null) lLoginId = "";
String lPassword = request.getParameter("password");
if (StringUtils.isBlank(lPassword)) lPassword = "7c4a8d09ca3762af61e59520943dc26494f8941b";//123456
String lMessage = null;
if (StringUtils.isNotBlank(lLoginId) && StringUtils.isNotBlank(lDomain)) {
    ExecutionContext lExecutionContext = new ExecutionContext(null);
    IAppUserBean lAppUserBean = AuthenticationHandler.getInstance().getUserDataSource().getUserBean(lExecutionContext, lDomain, lLoginId);
	String lOldPassword = lAppUserBean.getPassword1();
	lAppUserBean.setPassword1(lPassword);
	lMessage = "Password changed. Old password : " + lOldPassword;
}
if (lMessage == null) lMessage = "";
else System.out.println(lMessage);
%>
<html>
<head>
<script>
function submitForm() {
	document.frmMain.submit();
}
</script>
</head>
<body>
Message: <%=lMessage %>
<form id=frmMain name=frmMain method=POST action=Set.jsp>
Domain : <input type=text id="domain" name="domain" value="<%=lDomain%>">
<br>Login : <input type=text id="loginid" name="loginid" value="<%=lLoginId%>">
<br>Password : <input type=text id="password" name="password" value="<%=lPassword%>">
<br> <button type="button" onClick=javascript:submitForm()>Change</button>
 </form>
</body>
</html>
