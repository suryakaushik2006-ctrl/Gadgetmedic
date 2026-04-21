<%@include file="common.jsp"%>
<%
String[] lConnDetails = getConnectionDetails(application);
String lJdbcDriver = null;
String lTableJsp = null;
if (lConnDetails != null) {
    lJdbcDriver = lConnDetails[0];
	if ("com.mysql.cj.jdbc.Driver".equals(lJdbcDriver))// mysql
		lTableJsp="table_mysql.jsp";
	else if ("oracle.jdbc.OracleDriver".equals(lJdbcDriver) || "oracle.jdbc.pool.OracleDataSource".equals(lJdbcDriver))// oracle
		lTableJsp="table_oracle.jsp";
	else if ("net.sourceforge.jtds.jdbc.Driver".equals(lJdbcDriver))// mssql
		lTableJsp="table_mssql.jsp";
}
%>
<html>
<head>
<script src="scripts/jquery-1.11.1.min.js"></script>
<script>
var curEntity=null, curTemplate=null;
$(document).ready(function() {
<% if (lConnDetails == null) {%>
	location.href="settings.jsp";
<% } %>
	$.ajaxSetup(
		{
			timeout: 30000,
			cache: false,
		});
	$('form').submit(function(){return false});
	$('#btnFolder').on('click', function(pEvent) {
		$.ajax( {
	        url: 'entities.jsp',
			dataType: "json",
		    contentType: "application/json",
	        type: 'GET',
	        success: function( pObj, pStatus, pXhr) {
	        	var lSel$ = $('#selEntities');
	        	lSel$.empty();
	        	$.each(pObj, function(pIndex, pValue) {
	        		lSel$.append($('<option>',pValue));
				});
	        },
	    	error: errorHandler,
	    });
	});
	$('#btnCode').on('click', function(pEvent) {
		var lEntity = $('#selEntities').val();
		var lTemplate = $('#selTemplates').val();
		if (lEntity && lTemplate) {
			$('#txtCode').val("Fetching. Please wait....");
			var lUrl = lTemplate;
			lUrl+=lUrl.indexOf('?')>0?'&':'?';
			lUrl+='config='+lEntity;
			$.ajax( {
		        url: lUrl,
		        type: 'GET',
		        async: false,
		        success: function( pText) {
		        	$('#txtCode').val(pText);
		        	curEntity = lEntity;
		        	curTemplate = lTemplate;
		        },
		    	error: errorHandler,
		    });			
		}
	});
	$('#btnCreate').on('click', function(pEvent) {
		var lEntity = $('#selEntities').val();
		var lTemplate = $('#selTemplates').val();
		if (lEntity && lTemplate) {
			if (lEntity != curEntity || lTemplate != curTemplate) {
				alert("Please regenerate code.");
				return;
			}
			var lData = {"config":lEntity, "template":lTemplate, "force":$('#chkForce').is(':checked')?'Y':'N', "temp":$('#chkTemp').is(':checked')?'Y':'N', "code":$('#txtCode').val()};
			$.ajax( {
		        url: 'create.jsp',
		        data: lData,
		        type: 'POST',
		        async: false,
		        success: function( pText) {
		        	alert(pText);
		        },
		    	error: errorHandler,
		    });			
		}
	});
	$('#btnCreateAll').on('click', function(pEvent) {
		var lTemplates = ["bean.jsp","resource.jsp","bo.jsp","jsp.jsp"];
		$.each(lTemplates, function(pIndex, pValue){
			$('#selTemplates').val(pValue);
			$('#btnCode').trigger('click');
			$('#btnCreate').trigger('click');
		});
	});
	$('#btnFolder').trigger('click');
});
var errorHandler = function( pXhr, pStatus, pError ) {
    alert(pXhr.responseText + "\n" + pStatus + "\n" + pError);
};
</script>
</head>
<body>
<form>
<div style="width:100%;height:95%;display:table;">
	<div style="display:table-row;height:1px">
		<a href="settings.jsp">Settings</a>
		<button id=btnFolder>Get</button>
		<select id=selEntities>
		</select>
		<select id=selTemplates>
		<option value="<%=lTableJsp%>"><%=lTableJsp%></option>
		<option value="<%=lTableJsp%>?audit=Y"><%=lTableJsp%>(Audit)</option>
		<option value="bean.jsp">bean</option>
		<option value="resource.jsp">resource</option>
		<option value="bo.jsp">bo</option>
		<option value="uploader.jsp">uploader</option>
		<option value="jsp.jsp">jsp</option>
		<option value="json.jsp">json</option>
		</select>
		<button id=btnCode>Code</button>
		
		<button id=btnCreate>Create</button>
		<button id=btnCreateAll>Create All</button>
		<label>Overwrite <input type=checkbox id=chkForce></label>
		<label>Temporary<input type=checkbox id=chkTemp></label>  
	</div>
	<div style="display:table-row;height:auto;">
		<textarea id=txtCode style="width:100%;height:100%"></textarea>
	</div>
</div>
</form>
</body>
</html>