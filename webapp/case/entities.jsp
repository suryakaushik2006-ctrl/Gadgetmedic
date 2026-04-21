<%@page import="java.io.FilenameFilter, java.util.ArrayList, java.io.File"%>
<%@include file="common.jsp"%>
<%!
%><%
response.setContentType("application/json");
File lFolder = new File(getConfigFolder(application));
ArrayList<File> lList = new ArrayList<File>();
appendFiles(lFolder, lList);
boolean lFirst = true;
for (File lFile : lList) {
    String lPath = lFolder.toURI().relativize(lFile.toURI()).getPath();
%><%=lFirst?"[":"," %> {"value":"<%=lPath%>", "text":"<%=lPath%>"}
<%
lFirst = false;
}
%>]