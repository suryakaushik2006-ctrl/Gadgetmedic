<%@page import="com.xlx.commonn.bean.BeanFieldMeta.DataType, com.xlx.commonn.bean.BeanFieldMeta, com.xlx.commonn.bean.BeanMeta"%><%@include file="common.jsp"%><%!
String getDBDataType(BeanFieldMeta pBeanFieldMeta) {
    String lDBDataType = null;
    switch (pBeanFieldMeta.getDbDataType()) {
    case INTEGER: 
		lDBDataType = "number";
		break;
    case STRING: 
		lDBDataType = "varchar2(" + pBeanFieldMeta.getDbLength() + ")";
		break;
    case DECIMAL: 
		lDBDataType = "number(" + (pBeanFieldMeta.getIntegerLength().intValue() + pBeanFieldMeta.getDecimalLength().intValue()) + "," + pBeanFieldMeta.getDecimalLength() + ")";
		break;
    case DATE: 
		lDBDataType = "date";
		break;
    case TIME: 
		lDBDataType = "date";
		break;
    case DATETIME: 
		lDBDataType = "date";
		break;
    }
    return lDBDataType;
}
%><%String lConfig = request.getParameter("config");
boolean lAudit = request.getParameter("audit") != null;
BeanMeta lBeanMeta = getBeanMeta(application,lConfig);%>CREATE TABLE <%=lBeanMeta.getTableName()%><%=lAudit?"_A":""%> (
<%for (BeanFieldMeta lBeanFieldMeta : lBeanMeta.getDatabaseFieldList()) {
    if (!lBeanFieldMeta.isNonDatabase()) {%>	<%=lBeanFieldMeta.getDbName() %> <%=getDBDataType(lBeanFieldMeta) %> <%=lBeanFieldMeta.isNotNull()?"NOT NULL":"" %>,
<%
    }
}
if (lAudit) {
%>	Action varchar2(1) NOT NULL,
	ActionTime date NOT NULL,
	UserId int NOT NULL
<%
} else {
%>	PRIMARY KEY (<%
boolean lFirst = true;
for (BeanFieldMeta lBeanFieldMeta : lBeanMeta.getPrimaryList()) {
%><%=lFirst?"":"," %><%=lBeanFieldMeta.getDbName() %><%
lFirst = false;
}
%>)
<%}%>)

