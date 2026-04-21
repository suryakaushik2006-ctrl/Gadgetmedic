<!DOCTYPE html>
<%@page import="com.xlx.common.registry.bean.RegistryEntryBean"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<html lang="en">
  <head>
	<title>Registry</title>
        <%@include file="includes.jsp" %>
        <link href="../css/bootstrap-datetimepicker.css" rel="stylesheet">
        <link href="../css/datatables.css" rel="stylesheet"/>
        <link href="../css/dataTables.bootstrap.css" rel="stylesheet">
    </head>
    <body class="skin-blue">
    <jsp:include page="header.jsp">
    	<jsp:param name="title" value="Registry" />
    	<jsp:param name="desc" value="Manage" />
    </jsp:include>
	<div id="regEntries">		
		<!-- frmSearch -->
		<div class="xform" id="frmSearch">
			<fieldset>
				<div class="row">
					<div class="col-sm-2"><section><label for="name" class="label">Name:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<input type="text" id="name" placeholder="Name">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
				</div>
			</fieldset>
			<fieldset>
				<div class="row">
					<div class="col-sm-12">
						<div class="btn-group pull-right">
							<button type="button" class="btn btn-primary" id=btnSearch><span class="fa fa-search"></span> Search</button>
							<button type="button" class="btn btn-default" id=btnViewEntry><span class="fa fa-pencil"></span> Modify</button>
							<button type="button" class="btn btn-default" id=btnReload><span class="fa fa-refresh"></span> Reload Cache</button>
						</div>
					</div>
				</div>
			</fieldset>
			<fieldset>
				<div class="row">
					<div class="col-sm-12">
						<table class="table table-condensed table-bordered " id="tblData" data-scroll-y="300px">
							<thead><tr>
								<th data-visible="false" data-name="id">Id</th>
								<th data-width="200px" data-name="name">Name</th>
								<th data-width="300px" data-name="value">Value</th>
								<th data-width="300px" data-name="description">Description</th>
							</tr></thead>
						</table>
					</div>
				</div>
			</fieldset>
		</div>
		<!-- frmSearch -->
		
		<div class="xform" style="display:none" id="frmEntry">
			<section>
				<div class="panel panel-default placebids">
					<fieldset class="form-horizontal">
					</fieldset>
					<fieldset>
						<div class="row">
							<div class="col-sm-12">
								<div class="btn-group pull-right">
									<button type="button" class="btn btn-close" id=btnCloseEntry><span class="fa fa-close"></span> Close</button>
								</div>
							</div>
						</div>
					</fieldset>
				</div>
			</section>
		</div>
		<!-- frmMain -->
		<div class="xform box box-danger" style="display:none" id="frmMain">
		</div>
		<!-- frmMain -->
	</div>

	<div id="divEntryForm"></div>
	
	<%@include file="footer.jsp" %>
   	<script src="../js/bootstrap-datetimepicker.js"></script>
   	<script src="../js/datatables.js"></script>
   	<!-- new inc -->
	<script src="../js/dataTables.bootstrap.js"></script>
<script id="tplValue" type="text/x-handlebars-template">
<div class="row"><div class="col-sm-3"><b>Name:</b></div><div class="col-sm-9">{{name}}</div></div>
<div class="row"><div class="col-sm-3"><b>Desc:</b></div><div class="col-sm-9">{{desc}}
<ul>
{{#each cols}}
<li><b>{{name}}:</b> {{desc}}</li>
{{/each}}
</ul>
</div></div>
<hr>
{{#multi}}
<div class="row"><div class="col-sm-12"><button class="btn btn-default pull-right" onClick="javascript:openEntryForm(-1)"><span class="fa fa-plus"></span> Add</button></div></div>
{{/multi}}
<table class="table table-hover">
<thead><tr><th> </th>
{{#each cols}}
<th>{{name}}</th>
{{/each}}
</tr></thead>
<tbody>
{{#each rows}}
<tr>
<td style="border-bottom-width:0px;"><button class="btn btn-sm btn-link" onClick="javascript:openEntryForm({{@index}})"><span class="fa fa-pencil"></span> Edit</button>
<button class="btn btn-sm btn-link" onClick="javascript:deleteEntry({{@index}})"><span class="fa fa-remove"></span> Remove</button></td>
{{#each vals}}<td>{{.}}</td>
{{/each}}
</tr>
{{/each}}
</tbody>
</table>
</script>
<script id="tplForm" type="text/x-handlebars-template">
<div id="contRegistryForm">
	<div class="xform" style="display:none" id="frmSearch"></div>
		<div class="xform" id="frmMain">
				<fieldset class="form-horizontal">
{{#each cols}}
					<div class="row">
						<div class="col-sm-4"><section><label for="{{name}}" class="label">{{name}}:</label></section></div>
						<div class="col-sm-8">
							<section class="input">
{{#ifIn dataType 'DATETIME' 'DATE' 'TIME'}}
							<input type="text" id="{{name}}" placeholder="{{name}}" data-role="datetimepicker">
{{else}}
							<input type="text" id="{{name}}" placeholder="{{name}}">
{{/ifIn}}
							<b class="tooltip tooltip-top-right"></b></section>
							<section class="view"></section>
						</div>
					</div>
{{/each}}
				</fieldset>
				<footer>
					<div class="btn-group pull-right">
						<input type="hidden" id="reId">
						<input type="hidden" id="revId">
						<button type="button" class="btn btn-primary" id=btnSave><span class="fa fa-save"></span> Save</button>
						<button type="button" class="btn btn-close" id=btnClose><span class="fa fa-close"></span> Close</button>
					</div>
				</footer>
		</div>
	</div>
</div>
</script>
<script type="text/javascript">
var crudRegEntries$ = null, crudRegEntries = null;
var crudRegForm$ = null, crudRegForm = null;
var tplValue,tplForm,reId,data;
$(document).ready(function() {
	tplValue=Handlebars.compile($('#tplValue').html());
	tplForm=Handlebars.compile($('#tplForm').html());
	var lFormConfig = <%=BeanMetaFactory.getInstance().getBeanMeta(RegistryEntryBean.class).getJsonConfig()%>;
	var lConfig = {
			resource: "registry",
			autoRefresh: true
	};
	lConfig = $.extend(lConfig, lFormConfig);
	crudRegEntries$ = $('#regEntries').xcrudwrapper(lConfig);
	crudRegEntries = crudRegEntries$.data('xcrudwrapper');
	$('#btnViewEntry').on('click', function() {
		var lSelected = crudRegEntries.getSelectedRow().data();
		if (lSelected != null) {
			reId = crudRegEntries.selectedRowKey(lSelected);
			openRegistryEntry();
		} else {
			alert('Please select a row.');
		}
	});
	
	$('#btnReload').on('click', function() {
		confirm('You are about to reload registry cache. Are you sure?','Confirmation','Yes',function(pYes) {
			if (pYes) {
				$.ajax( {
		            url: 'registry/reload',
		            type: 'GET',
		            success: function( pObj, pStatus, pXhr) {
		            	alert("Registry reloaded successfully");
		            },
		        	error: errorHandler
		        });					
			}
		});
	});
	$('#btnCloseEntry').on('click', function() {
		$('#frmEntry').hide();
		crudRegEntries.showSearchForm();
	});
});
function openRegistryEntry() {
	$.ajax({
        url: 'registry/' + reId,
        type: 'GET',
        success: function( pObj, pStatus, pXhr) {
        	data=pObj;
        	$('#frmEntry fieldset.form-horizontal').html(tplValue(data));
        	$('#divEntryForm').html(tplForm(data));
        	$('#frmSearch').hide();
        	$('#frmEntry').show();
        	var lUpdateFields=[];
        	var lCols=data.cols.slice();
        	lCols.push({name:"reId", dataType:"INTEGER"});
        	lCols.push({name:"revId", dataType:"INTEGER"});
        	$.each(lCols, function(pIdx,pVal){
        		lUpdateFields.push(pVal.name);
        	});
        	var lConfig={fields:lCols,fieldGroups:{update:lUpdateFields},saveHandler:saveHandler, closeHandler:closeHandler};
        	crudRegForm$ = $('#contRegistryForm').xcrudwrapper(lConfig);
        	crudRegForm = crudRegForm$.data('xcrudwrapper');
        },
    	error: errorHandler
    });
}
function openEntryForm(pIdx) {
	var lData={reId:reId};
	if (pIdx >= 0) {
		lData.revId=data.rows[pIdx].id;
		$.each(data.cols, function(pIndex, pVal) {
			var lValue=data.rows[pIdx].vals[pIndex];
			if (lValue=='') lValue=null;
			lData[pVal.name]=lValue;
		});
	}
	crudRegForm.options.mainForm.setValue(lData);
	crudRegForm.options.mainForm.setMode("update");
	crudRegForm.showMainForm(false);
	$('#frmEntry').hide();
}
function deleteEntry(pIdx) {
	var lData={reId:reId,revId:data.rows[pIdx].id};
	var lUrl = 'registry/'+reId+'/'+(data.rows[pIdx].id==null?'-1':data.rows[pIdx].id);
	confirm('You are about to delete the selected record. Are you sure?','Confirmation','Yes',function(pYes) {
		if (pYes) {
			$.ajax( {
	            url: lUrl,
	            type: 'DELETE',
	            success: function( pObj, pStatus, pXhr) {
	            	alert("Deleted successfully", "Information", function() {
	            		openRegistryEntry();
	            	});
	            },
	        	error: errorHandler
	        });					
		}
	});
}
function saveHandler() {
	var lErrors = crudRegForm.options.mainForm.check();
	if ((lErrors != null) && (lErrors.length > 0)) {
		crudRegForm.showError();
		return false;
	}
	var lData = crudRegForm.options.mainForm.getValue();
	$.ajax( {
           url: 'registry',
           type: crudRegForm.options.mainForm.method,
           data:JSON.stringify(lData),
           success: function( pObj, pStatus, pXhr) {
           		alert("Saved successfully", "Information", function() {
           			crudRegForm.showSearchForm();
           			openRegistryEntry();
           		});
           },
       	error: errorHandler
       });					
}
function closeHandler() {
	crudRegForm.options.mainForm.setValue(null);
	crudRegForm.options.mainForm.setMode(null);
	crudRegForm.showSearchForm();
	openRegistryEntry();
}
</script>

</body>
</html>