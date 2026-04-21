<%@page import="com.xlx.commonn.bean.BeanMeta, java.sql.Statement, java.sql.Connection"%><%@include file="common.jsp"%><%
String lConfig = request.getParameter("config");
BeanMeta lBeanMeta = getBeanMeta(application,lConfig);
String lTemplate = request.getParameter("template");
boolean lForce = "Y".equals(request.getParameter("force"));
boolean lTemp = "Y".equals(request.getParameter("temp"));
String lCode = request.getParameter("code");
StringBuilder lResponse = new StringBuilder();
String[] lPackageClass = getPackageClassName(lConfig);
String lPackageFolder = lPackageClass[0].replace('.', File.separatorChar);
if (lTemplate.startsWith("table")) {
	boolean lAudit=(lTemplate.indexOf("?audit")>0);
    if (lForce) lResponse.append(dropTable(application, lConfig, lAudit)).append("\n");
    lResponse.append(createTable(application, lCode));
} else if ("bean.jsp".equals(lTemplate)) {
    lResponse.append(writeFile(getJavaFolder(application,lTemp) + lPackageFolder + File.separator + "bean" + File.separator + lPackageClass[1] + "Bean.java", lCode, lForce));
} else if ("resource.jsp".equals(lTemplate)) {
    lResponse.append(writeFile(getJavaFolder(application,lTemp) + lPackageFolder + File.separator + "rest" + File.separator + lPackageClass[1] + "Resource.java", lCode, lForce));
} else if ("bo.jsp".equals(lTemplate)) {
    lResponse.append(writeFile(getJavaFolder(application,lTemp) + lPackageFolder + File.separator + "bo" + File.separator + lPackageClass[1] + "BO.java", lCode, lForce));
} else if ("uploader.jsp".equals(lTemplate)) {
    lResponse.append(writeFile(getJavaFolder(application,lTemp) + lPackageFolder + File.separator + "bo" + File.separator + lPackageClass[1] + "Uploader.java", lCode, lForce));
} else if ("jsp.jsp".equals(lTemplate)) {
    lResponse.append(writeFile(getJspFolder(application,lTemp) + File.separator + lBeanMeta.getName().toLowerCase() + ".jsp", lCode, lForce));
}
%><%=lResponse.toString()%>