<%@page import="com.xlx.commonn.bean.BeanFieldMeta.DataType, com.xlx.commonn.bean.BeanFieldMeta, com.xlx.commonn.bean.BeanMeta"%><%@include file="common.jsp"%><%
String lConfig = request.getParameter("config");
BeanMeta lBeanMeta = getBeanMeta(application,lConfig);
%><%=lBeanMeta.getJsonConfig()%>