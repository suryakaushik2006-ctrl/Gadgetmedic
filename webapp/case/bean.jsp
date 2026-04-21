<%@page import="com.xlx.commonn.IKeyValEnumInterface,java.util.TreeMap,java.util.Map,java.util.HashMap,java.util.ArrayList,com.xlx.commonn.bean.BeanFieldMeta.DataType, com.xlx.commonn.bean.BeanFieldMeta, com.xlx.commonn.bean.BeanMeta,com.xlx.commonn.bean.BeanFieldMeta.DataSetType"%><%@include file="common.jsp"%><%!%><%String lConfig = request.getParameter("config");
BeanMeta lBeanMeta = getBeanMeta(application, lConfig);
String[] lPackageClass = getPackageClassName(lConfig);
String lPackage = lPackageClass[0];
String lClassName = lPackageClass[1];
Map<String, String> lImportList = new TreeMap<String, String>();
Map<String, String> lEnumList = new TreeMap<String, String>();
ArrayList<String[]> lStaticFields = new ArrayList<String[]>();
ArrayList<FieldDetailBean> lFields = new ArrayList<FieldDetailBean>();
for (BeanFieldMeta lBeanFieldMeta : lBeanMeta.getFieldList()) {
    lFields.add(getJavaDataTypeDetails(lBeanFieldMeta,lImportList,lEnumList,lStaticFields));
}%>package <%=lPackage%>.bean;

<%
for (String lImportClass : lImportList.keySet()) {
%>import <%=lImportClass %>;
<%
}
%><%
for (String lImportClass : lEnumList.keySet()) {
	int lPos = lImportClass.lastIndexOf('.');
	if ((lPos < 0) || (lImportClass.substring(0, lPos).equals(lPackage + ".bean"))) continue;
%>import <%=lImportClass %>;
<%
}
%>
public class <%=lClassName %>Bean {
<%
for (String[] lStaticField : lStaticFields) {
%>    public enum <%=lStaticField[0] %> implements IKeyValEnumInterface<<%=lStaticField[1] %>>{
        <%=lStaticField[2] %>;
        
        private final <%=lStaticField[1] %> code;
        private final String desc;
        private <%=lStaticField[0] %>(<%=lStaticField[1] %> pCode, String pDesc) {
            code = pCode;
            desc = pDesc;
        }
        public <%=lStaticField[1] %> getCode() {
            return code;
        }
        public String toString() {
        	return desc;
        }
    }
<%
}
%>
<%
for (FieldDetailBean lField : lFields) {
%>    private <%=lField.javaDataType %> <%=lField.fieldName %>;
<%
}
for (FieldDetailBean lField : lFields) {
%>
    public <%=lField.javaDataType %> get<%=lField.initCapsName %>() {
        return <%=lField.fieldName %>;
    }

    public void set<%=lField.initCapsName %>(<%=lField.javaDataType %> p<%=lField.initCapsName %>) {
        <%=lField.fieldName %> = p<%=lField.initCapsName %>;
    }
<%
}
%>
	@Override
	public String toString() {
		return super.toString();
	}
}