<%@page import="org.apache.commons.lang.StringUtils"%>
<%@page import="java.io.FilenameFilter, java.util.ArrayList, java.io.File"%>
<%@include file="common.jsp"%>
<html>
<head>
<style>
table td {
vertical-align:top;
}
</style>
</head>
<body>
<table border=1>
<%
File lFolder = new File(getConfigFolder(application));
ArrayList<File> lList = new ArrayList<File>();
appendFiles(lFolder, lList);
boolean lFirst = true;
for (File lFile : lList) {
    String lConfig = lFolder.toURI().relativize(lFile.toURI()).getPath();
	BeanMeta lBeanMeta = getBeanMeta(application,lConfig);
	if (lBeanMeta.getTableName() == null) continue;
%>
<tr>
<td colspan=2><h3><%=lBeanMeta.getTableName()==null?lBeanMeta.getName():lBeanMeta.getTableName()%></h3></td>
<td colspan=8><%=lBeanMeta.getDesc() %></td>
</tr>
<tr>
<td><b>Label</b></td>
<td><b>Name</b></td>
<td><b>Data Type</b></td>
<td><b>Field Type</b></td>
<td><b>Attributes</b></td>
<td><b>Value Range</b></td>
<td><b>Multi Value</b></td>
<td><b>Conversions</b></td>
<td><b>Pattern</b></td>
<td><b>Allowed Values</b></td>
</tr>
<%
for (BeanFieldMeta lBeanFieldMeta : lBeanMeta.getFieldList()) {
%>
<tr>
<td><%=lBeanFieldMeta.getLabel() %></td>
<td><%=lBeanFieldMeta.getName() %></td>
<td><%
out.print(lBeanFieldMeta.getDataType());
if (lBeanFieldMeta.getDataType() == BeanFieldMeta.DataType.STRING) {

    if ((lBeanFieldMeta.getMinLength() != null) || (lBeanFieldMeta.getMaxLength() != null)) {
        out.print("(" + (lBeanFieldMeta.getMinLength()==null?lBeanFieldMeta.isNotNull()?"1":"0":lBeanFieldMeta.getMinLength()));
        out.print(" to " + lBeanFieldMeta.getMaxLength() + ")");
    }
} else if (lBeanFieldMeta.getDataType() == BeanFieldMeta.DataType.INTEGER) {
    if (lBeanFieldMeta.getIntegerLength() != null)
    	out.print("(" + lBeanFieldMeta.getIntegerLength() + ")");
}
else if (lBeanFieldMeta.getDataType() == BeanFieldMeta.DataType.DECIMAL) {
    out.print("(" + (lBeanFieldMeta.getIntegerLength()==null?"*":lBeanFieldMeta.getIntegerLength()) + "," + (lBeanFieldMeta.getDecimalLength()==null?"*":lBeanFieldMeta.getDecimalLength()) + ")");
}
%></td>
<td><%=lBeanFieldMeta.getFieldType()==BeanFieldMeta.FieldType.NORMAL?"":lBeanFieldMeta.getFieldType() %></td>
<td><%=StringUtils.join(new String[]{lBeanFieldMeta.isNotNull()?"Not Null":null, lBeanFieldMeta.isNotBlank()?"Not Blank":null, lBeanFieldMeta.isNonDatabase()?"Non Database":null, lBeanFieldMeta.isNonJson()?"Non Json":null}, " ") %></td>
<td><%=lBeanFieldMeta.getMinValueLong()!=null?lBeanFieldMeta.getMinValueLong():lBeanFieldMeta.getMinValueDecimal()!=null?lBeanFieldMeta.getMinValueDecimal():lBeanFieldMeta.getMinValueDate()!=null?lBeanFieldMeta.getMinValueDate():lBeanFieldMeta.getMinValueDateKeyword()!=null?lBeanFieldMeta.getMinValueDateKeyword():"*" %>
 to <%=lBeanFieldMeta.getMaxValueLong()!=null?lBeanFieldMeta.getMaxValueLong():lBeanFieldMeta.getMaxValueDecimal()!=null?lBeanFieldMeta.getMaxValueDecimal():lBeanFieldMeta.getMaxValueDate()!=null?lBeanFieldMeta.getMaxValueDate():lBeanFieldMeta.getMaxValueDateKeyword()!=null?lBeanFieldMeta.getMaxValueDateKeyword():"*" %></td>
<td><%=!lBeanFieldMeta.isAllowMultiple()?"":(lBeanFieldMeta.getMinItems()==null?"":"Min:"+lBeanFieldMeta.getMinItems()) + (lBeanFieldMeta.getMaxItems()==null?"":" Max:"+lBeanFieldMeta.getMaxItems()) %></td>
<td><%=lBeanFieldMeta.getConversion()==null?"":StringUtils.join(lBeanFieldMeta.getConversion().toArray(), ",") %></td>
<td><%=lBeanFieldMeta.getPattern()==null?"":lBeanFieldMeta.getPattern() %></td>
<td>
<%=lBeanFieldMeta.getDataSetResourceUrl()==null?"":lBeanFieldMeta.getDataSetResourceUrl() %>
<%
if (lBeanFieldMeta.getDataSetKeyValueList() != null) {
    for (IKeyValEnumInterface lKeyVal:lBeanFieldMeta.getDataSetKeyValueList()) {
        out.print(lKeyVal.getCode() + "-" + lKeyVal + "<br>");
    }
}
else if (lBeanFieldMeta.getDataSetValueList() != null) {
    for (Object lObject:lBeanFieldMeta.getDataSetValueList()) {
        out.print(lObject + "<br>");
    }
}
%>
</td>
</tr>
<%
}
%>
<%
}
%>
</table>
</body>
</html>
