<%@page import="groovy.json.JsonBuilder"%>
<%@page import="org.apache.commons.lang.StringEscapeUtils"%>
<%@page import="com.xlx.commonn.bean.BeanFieldMeta"%>
<%@page import="java.util.List"%>
<%@page import="com.xlx.commonn.CommonAppConstants"%>
<%@page import="com.xlx.commonn.bean.BeanMeta"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.Enumeration"%>
<%
BeanMeta lBeanMeta = (BeanMeta)request.getAttribute(CommonAppConstants.ATTR_BEANMETA);
List<String> lLovFields = (List<String>)request.getAttribute(CommonAppConstants.ATTR_LOVFIELDS);
List<String> lGridFields = (List<String>)request.getAttribute(CommonAppConstants.ATTR_LOVGRIDFIELDS);
List<BeanFieldMeta> lGridFieldList = null;
String lResource = (String)request.getAttribute(CommonAppConstants.ATTR_RESOURCE);
Long lLimitRows = (Long)request.getAttribute(CommonAppConstants.ATTR_LIMITROWS);
boolean lMultiple = "Y".equals(request.getParameter("mult"));
Map<String, Object> lParameterMap = new HashMap<String, Object>();
Enumeration<String> lParamNames = request.getParameterNames();
while (lParamNames.hasMoreElements()) {
	String lParamName = lParamNames.nextElement();
	String[] lParamValues = request.getParameterValues(lParamName);
	if ((lParamValues != null) && (lParamValues.length > 0)) {
		if (lParamValues.length == 1)
			lParameterMap.put(lParamName, lParamValues[0]);
		else
			lParameterMap.put(lParamName, lParamValues);
	}
}
String lParameterMapJson = new JsonBuilder(lParameterMap).toString();
List<String> lKeyFields = (List<String>)request.getAttribute(CommonAppConstants.ATTR_KEYFIELDS);
String lKeyFieldsJson = new JsonBuilder(lKeyFields).toString();
List<BeanFieldMeta> lFieldList = lBeanMeta.getFieldMetaList(null, lLovFields);
if(lGridFields == null) {
	lGridFieldList = lFieldList;
} else {
	lGridFieldList = lBeanMeta.getFieldMetaList(null, lGridFields);
}
%>
	<div class="content no-padding" id="contLov">
		<div class="xform" id="frmSearch">
			<fieldset>
<% for (BeanFieldMeta lBeanFieldMeta : lFieldList) { 
    if (lBeanFieldMeta.getDataSetType() != null) {
%>				<div class="row">
					<div class="col-sm-4"><section><label for="<%=lBeanFieldMeta.getName() %>" class="label"><%=lBeanFieldMeta.getLabel() %>:</label></section></div>
					<div class="col-sm-8">
						<section class="select">
						<select id="<%=lBeanFieldMeta.getName()%>"><option value="">Select <%=lBeanFieldMeta.getLabel()%></option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
				</div>
<%        
    } else {
        BeanFieldMeta.DataType lDataType = lBeanFieldMeta.getDataType();
        if ((lDataType == BeanFieldMeta.DataType.DATE) || (lDataType == BeanFieldMeta.DataType.TIME) || (lDataType == BeanFieldMeta.DataType.DATETIME)) {
%>				<div class="row">
					<div class="col-sm-4"><section><label for="<%=lBeanFieldMeta.getName()%>" class="label"><%=lBeanFieldMeta.getLabel()%>:</label></section></div>
					<div class="col-sm-8">
						<section class="input">
						<i class="icon-append fa fa-clock-o"></i>
						<input type="text" id="<%=lBeanFieldMeta.getName()%>" placeholder="<%=lBeanFieldMeta.getLabel()%>" data-role="datetimepicker">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
<%        
        } else {
%>				<div class="row">
					<div class="col-sm-4"><section><label for="<%=lBeanFieldMeta.getName()%>" class="label"><%=lBeanFieldMeta.getLabel()%>:</label></section></div>
					<div class="col-sm-8">
						<section class="input">
						<input type="text" id="<%=lBeanFieldMeta.getName()%>" placeholder="<%=lBeanFieldMeta.getLabel()%>">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
<%        
        }
    }
} %>			
			</fieldset>
			<fieldset>
				<div class="row">
					<div class="col-sm-8 text-warning" id="divMessage">
						
					</div>
					<div class="col-sm-4">
						<div class="btn-group pull-right">
							<button type="button" class="btn btn-primary" id=btnSearch><span class="fa fa-search"></span> Search</button>
							<button type="button" class="btn btn-default" id=btnSelect><span class="fa fa-plus"></span> Add</button>
							<button type="button" class="btn btn-default" id=btnFilter><span class="fa fa-filter"></span> Filter</button>
						</div>
					</div>
				</div>
			</fieldset>
			<fieldset>
				<div class="row">
					<div class="col-sm-12">
						<table class="table table-bordered table-condensed" id="tblData" data-auto-width="true" <%=lMultiple?"data-selector='multiple'":"" %>>
							<thead><tr>
	<%
boolean lFirst = true;
for (BeanFieldMeta lBeanFieldMeta : lGridFieldList) {
%>								<th data-name="<%=lBeanFieldMeta.getName()%>" <%=lFirst?"data-class-name='select-checkbox'":""%>><%=lBeanFieldMeta.getLabel() %></th>
<%    
	lFirst = false;
}
%>
							</tr></thead>
						</table>
					</div>
				</div>
			</fieldset>
		</div>
	</div>
	
	<script>
	function initLov(pCallback) {
		var lFormConfig = <%=lBeanMeta.getJsonConfig()%>;
		var lConfig = {
				resource: "<%=lResource%>"
				,preSearchHandler:function(pFilter) {
<%if (lLimitRows != null) {%>
					pFilter.<%=CommonAppConstants.ATTR_LIMITROWS%> = <%=lLimitRows%>+1;
<% } %>
					$.extend(pFilter,<%=lParameterMapJson%>);
					return true;
				}
<%if (lLimitRows != null) {%>
				,postSearchHandler:function(pData) {
					if (pData.length > <%=lLimitRows%>) {
						pData.length = <%=lLimitRows%>;
						showAlertBox(DANGER,"Limiting number of records displayed to <%=lLimitRows%>. Please refine filters.",5000);
					}
					return true;
				}
<% } %>
				,tableConfig : {
					"stateSave":false
					,"dom": 't<"row"<"col-sm-6"i><"col-sm-6"p>>'
					,"dataTableHeight" : function(pCrudWrapper) {
						return $(window).height() 
							- pCrudWrapper.options.searchForm$.children("fieldset:first-child").outerHeight()
							- pCrudWrapper.options.searchForm$.children("fieldset:nth-child(2)").outerHeight()
							- 200;
					}
<% if (lMultiple) { %>
					,"select": {
						style:'os',
						clearSelectionOnPaging: true
					}
<% } %>
				}
		};
		lConfig = $.extend(lConfig, lFormConfig);
		var lCrudLov$ = $('#contLov').xcrudwrapper(lConfig);
		lCrudLov$.find("#btnSelect").off('click').on('click', function(){
			var lCrudLov = $('#contLov').data('xcrudwrapper');
			var lSelectedRows = lCrudLov.getSelectedRowsData();
			if (!!!lSelectedRows || !$.isArray(lSelectedRows))
				lSelectedRows=[lSelectedRows];
			if (pCallback) {
				var lData = [];
				var lKeyFields = <%=lKeyFieldsJson%>;
				$.each(lSelectedRows, function(pIdx, pVal){
					var lRowData=[];
					$.each(lKeyFields,function(pIdx,pField){
						lRowData.push(pVal[pField]);
					})
					lData.push(lRowData.join('^'));
				});
				var lAddCount = pCallback(lData);
<% if (lMultiple) { %>
				showAlertBox(INFO, lAddCount + " value(s) added to the list.", 5000);
<% } else { %>
				closeRemotePage();
<% } %>
			}
		});
	}
	</script>
