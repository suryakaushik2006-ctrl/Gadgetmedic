<%@page import="com.xlx.commonn.IKeyValEnumInterface,java.util.TreeMap,java.util.Map,java.util.HashMap,java.util.ArrayList,com.xlx.commonn.bean.BeanFieldMeta.DataType, com.xlx.commonn.bean.BeanFieldMeta, com.xlx.commonn.bean.BeanMeta,com.xlx.commonn.bean.BeanFieldMeta.DataSetType"%><%@include file="common.jsp"%><%!
String JSTART = "<"+"%";
String JEND = "%"+">";
%><%
String lConfig = request.getParameter("config");
BeanMeta lBeanMeta = getBeanMeta(application,lConfig);
String[] lPackageClass = getPackageClassName(lConfig);
String lPackage = lPackageClass[0];
String lClassName = lPackageClass[1];
String lLowerClassName = initLower(lClassName);
boolean lDateTimePicker = false, lMultiSelect = false;
for (BeanFieldMeta lBeanFieldMeta : lBeanMeta.getFieldList()) {
	if (lBeanFieldMeta.isAllowMultiple() && (lBeanFieldMeta.getDataSetType() != null))
		lMultiSelect = true;
	if ((lBeanFieldMeta.getDataType()==BeanFieldMeta.DataType.DATE)||(lBeanFieldMeta.getDataType()==BeanFieldMeta.DataType.DATE)||(lBeanFieldMeta.getDataType()==BeanFieldMeta.DataType.DATE))
		lDateTimePicker = true;
}
%><!DOCTYPE html>
<%=JSTART%>@page import="com.xlx.commonn.CommonAppConstants"<%=JEND%>
<%=JSTART%>@page import="<%=lPackage%>.bean.<%=lClassName%>Bean"<%=JEND%>
<%=JSTART%>@page import="com.xlx.commonn.BeanMetaFactory"<%=JEND%>
<%=JSTART%>
Boolean lNew = (Boolean)request.getAttribute(CommonAppConstants.PARAM_NEW);
boolean lNewBool = (lNew != null) && lNew.booleanValue();
String lModify = (String)request.getAttribute(CommonAppConstants.PARAM_MODIFY);
<%=JEND%>
<html>
	<head>
		<title><%=lBeanMeta.getDesc()%></title>
		<%=JSTART%>@include file="includes.jsp" <%=JEND%>
		<link href="../css/datatables.css" rel="stylesheet"/><% if (lDateTimePicker) {%>
		<link href="../css/bootstrap-datetimepicker.css" rel="stylesheet"/><% } %><% if (lMultiSelect) {%>
		<link href="../css/bootstrap-multiselect.css" rel="stylesheet"/><% } %>
	</head>
	<body class="skin-blue">
	<%="<jsp:include"%> page="header.jsp">
		<%="<jsp:param"%> name="title" value="<%=lBeanMeta.getDesc()%>" />
		<%="<jsp:param"%> name="desc" value="" />
	<%="</jsp:include>"%>

	<div class="container" id="cont<%=lClassName%>" <%=isMainFormInline(application)?"data-inline-form=\"true\"":""%>>		
		<div class="xform" <%=isMainListTemplate(application)?"":"style=\"display:none\"" %> id="frmSearch">
			<!-- <header><%=lBeanMeta.getDesc()%></header> -->
<%
if (isSearchFormModal(application)) {
%>
			<div class="modal fade" tabindex=-1><div class="modal-dialog"><div class="modal-content">
				<div class="modal-header">Filter
				<button class="btn btn-default btn-sm pull-right" data-dismiss="modal" title="Close"><i class="fa fa-remove"></i></button></div>
				<div class="modal-body">
<%=getForm(application, lBeanMeta, 4, 8, 5, BeanMeta.FIELDGROUP_FILTER, false, null, null) %>
				</div>
				<div class="modal-footer">
					<div class="btn-group pull-right">
						<button type="button" class="btn btn-primary" id=btnSearch><span class="fa fa-filter"></span> Filter</button>
						<button type="button" class="btn btn-default" id=btnFilterClr><span class="fa fa-eraser"></span> Clear</button>
					</div>
				</div>
			</div></div></div>
<%
} else {
%>			
<%=getForm(application, lBeanMeta, 2, 2, 3, BeanMeta.FIELDGROUP_FILTER, false, null, null) %>
<%
}
%>			
			<fieldset>
				<div class="row">
					<div class="col-sm-12">
						<div class="btn-group pull-right">
							<button type="button" class="btn btn-primary" id=btnSearch><span class="fa fa-search"></span> Search</button>
							<button type="button" class="btn btn-default" id=btnFilter><span class="fa fa-filter"></span> Filter</button>
							<button type="button" class="btn btn-default" id=btnNew><span class="fa fa-plus"></span> New</button>
							<button type="button" class="btn btn-default data-downloader" data-type="excel"><span class="fa fa-file-excel-o"></span> Download</button>
							<button type="button" class="btn btn-default data-downloader" data-type="csv"><span class="fa fa fa-file-text-o"></span> Download Csv</button>
							<button type="button" class="btn btn-default" id=btnUploadData><span class="fa fa-upload"></span> Upload</button>
							<button type="button" class="btn btn-default" id=btnModify><span class="fa fa-pencil"></span> Modify</button>
							<button type="button" class="btn btn-default" id=btnView><span class="fa fa-eye"></span> View</button>
							<button type="button" class="btn btn-default" id=btnRemove><span class="fa fa-minus"></span> Remove</button>
						</div>
					</div>
				</div>
			</fieldset>
			<fieldset>
				<div class="row">
					<div class="col-sm-12">
<%
if (isMainListTemplate(application)) {
%>
						<div id="divTemplateTableData" data-template-id="tpl<%=lClassName%>">
							<div>
<%=getTemplateTable(lBeanMeta, 8, null) %>
							</div>
							<div class="row">
								<div class="col-md-4 col-sm-4"></div>
								<div class="col-md-4 col-sm-4 text-center">
									<span id="elemCurPage"></span>.
									Page Size: <select class="" id="elemPageSize"></select>
								</div>
								<div class="col-md-4 col-sm-4 text-right">
									<ul class="pagination pagination-sm" style="margin:0px" id="elemPager"></ul>
								</div>
							</div>
						</div>
<%
} else {
%>
<%=getDataTable(lBeanMeta, 300, 6, null) %>
<%
}
%>
					</div>
				</div>
			</fieldset>
		</div>
<% if (isMainFormInline(application)) {%>
<%=getInlineForm(application, lBeanMeta, 2, null, true, null, null)%>
<% } else { %>		
<%
if (isMainFormModal(application)) {
%>		<div class="modal fade" tabindex=-1><div class="modal-dialog modal-xl"><div class="modal-content">
		<div class="modal-header"><%=lBeanMeta.getDesc()%>
			<button class="btn btn-default btn-sm pull-right" data-dismiss="modal" title="Close"><i class="fa fa-remove"></i></button>
		</div>
		<div class="modal-body"><div class="container">
<%
}
%>		<div class="xform"<%=isMainFormModal(application)?"":" style=\"display:none\""%> id="frmMain">
			<!-- <header><%=lBeanMeta.getDesc()%></header> -->
<%=getForm(application, lBeanMeta, 2, 4, 3, null, true, null, null)%>
			<footer>
				<div class="btn-group pull-right">
					<button type="button" class="btn btn-primary" id=btnSave><span class="fa fa-save"></span> Save</button>
					<button type="button" class="btn btn-primary" id=btnEdit><span class="fa fa-pencil"></span> Edit</button>
					<button type="button" class="btn btn-close" id=btnClose><span class="fa fa-close"></span> Close</button>
				</div>
			</footer>
		</div>
<%
if (isMainFormModal(application)) {
%>		</div></div></div></div></div>
<%
}
}// end else if (isListTa...)
%>	</div>

	<%=JSTART%>@ include file="footer.jsp" <%=JEND%>
	<script src="../js/datatables.js"></script><% if (lDateTimePicker) {%>
	<script src="../js/bootstrap-datetimepicker.js"></script><% } %><% if (lMultiSelect) {%>
	<script src="../js/bootstrap-multiselect.js"></script><% } %>
<% if (isMainListTemplate(application)) {%>
	<script src="../js/jquery.xtemplatetable.js"></script>
<%=getHandlebarTemplate(lBeanMeta, 1, lClassName, null, !isMainFormInline(application)) %>
<% }
if (isChildListTemplate(application)) {
	List<BeanFieldMeta> lFieldList = lBeanMeta.getJsonFieldList();
	for (BeanFieldMeta lBeanFieldMeta : lFieldList) {
		if (lBeanFieldMeta.getDataType() != DataType.OBJECT) continue;
		if (lBeanFieldMeta.isNonJson()) continue;
		if (lBeanFieldMeta.isAllowMultiple()) {
%><%=getHandlebarTemplate(lBeanFieldMeta.getObjectBeanMeta(), 1, initCaps(lBeanFieldMeta.getName()), null, !isChildFormInline(application)) %>
<%
		}
	}
 }%>
	<script type="text/javascript">
		var crud<%=lClassName%>$ = null;
		$(document).ready(function() {
			var lFormConfig = <%=JSTART%>=BeanMetaFactory.getInstance().getBeanMeta(<%=lClassName%>Bean.class).getJsonConfig()<%=JEND%>;
			var lConfig = {
					resource: "<%=lBeanMeta.getName().toLowerCase() %>",
					autoRefresh: true,
<%=JSTART%>
if (lNewBool) {
<%=JEND%>					new: true,
<%=JSTART%>
} else if (lModify != null) {
<%=JEND%>					modify: <%=JSTART%>=lModify<%=JEND%>,
<%=JSTART%>
}
<%=JEND%>			};
			lConfig = $.extend(lConfig, lFormConfig);
			crud<%=lClassName%>$ = $('#cont<%=lClassName%>').xcrudwrapper(lConfig);
		});
		
	</script>


</body>
</html>