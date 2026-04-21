<!DOCTYPE html>
<%@page import="com.xlx.commonn.CommonAppConstants"%>
<%@page import="com.xlx.samplen.test.bean.LocationBean"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<%
Boolean lNew = (Boolean)request.getAttribute(CommonAppConstants.PARAM_NEW);
boolean lNewBool = (lNew != null) && lNew.booleanValue();
String lModify = (String)request.getAttribute(CommonAppConstants.PARAM_MODIFY);
%>
<html>
	<head>
		<title>Locations</title>
		<%@include file="includes.jsp" %>
		<link href="../css/datatables.css" rel="stylesheet"/>
		<!-- <link href="../css/bootstrap-duallistbox.css" rel="stylesheet"/> -->
		<style>
			.rowMumbai {
				color:blue !important;
			}
			.rowDelhi {
				color:red !important;
			}
		</style>
	</head>
	<body class="skin-blue">
	<jsp:include page="header.jsp">
		<jsp:param name="title" value="Locations" />
		<jsp:param name="desc" value="" />
	</jsp:include>

	<div class="container" id="contLocation">		
		<div class="xform" style="display:none" id="frmSearch">
			<!-- <header>Locations</header> -->
			<div class="modal fade" tabindex=-1><div class="modal-dialog"><div class="modal-content">
			<div class="modal-header">Filter
			<button class="btn btn-default btn-sm pull-right" data-dismiss="modal" title="Close"><i class="fa fa-remove"></i></button></div>
			<div class="modal-body">
			<fieldset>
				<div class="row">
					<div class="col-sm-4"><section><label for="code" class="label">Code:</label></section></div>
					<div class="col-sm-8">
						<section class="input">
						<input type="text" id="code" placeholder="Code">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-4"><section><label for="name" class="label">Name:</label></section></div>
					<div class="col-sm-8">
						<section class="input">
						<input type="text" id="name" placeholder="Name">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-4"><section><label for="city" class="label">City:</label></section></div>
					<div class="col-sm-8">
						<section class="select">
						<select id="city"><option value="">Select City</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
					</div>
				</div>
			</fieldset>
			</div>
			<div class="modal-footer">
				<div class="btn-group pull-right">
					<button type="button" class="btn btn-primary" id=btnSearch><span class="fa fa-filter"></span> Filter</button>
					<button type="button" class="btn btn-default" id=btnFilterClr><span class="fa fa-eraser"></span> Clear</button>
				</div>
			</div>
			</div></div></div>
			<fieldset>
				<div class="row">
					<div class="col-sm-12">
						<div class="btn-group pull-left">
							<button type="button" class="btn btn-default secure" data-seckey="location-manage" id=btnNew><span class="fa fa-plus"></span> New</button>
							<button type="button" class="btn btn-default secure" data-seckey="location-manage" id=btnModify><span class="fa fa-pencil"></span> Modify</button>
							<button type="button" class="btn btn-default secure" data-seckey="location-manage" id=btnRemove><span class="fa fa-minus"></span> Remove</button>
							<button type="button" class="btn btn-default secure" data-seckey="location-upload" id=btnUploadData><span class="fa fa-upload"></span> Upload</button>
						</div>
						<div class="btn-group pull-right">
							<button type="button" class="btn btn-default" id=btnFilter><span class="fa fa-filter"></span> Filter</button>
							<button type="button" class="btn btn-default data-downloader" data-type="excel"><span class="fa fa-file-excel-o"></span> Download</button>
							<button type="button" class="btn btn-default data-downloader" data-type="csv"><span class="fa fa fa-file-text-o"></span> Download Csv</button>
							<button type="button" class="btn btn-default" id=btnView><span class="fa fa-eye"></span> View</button>
							<button type="button" class="btn btn-default" id=btnTest><span class="fa fa-eye"></span> Test</button>
						</div>
					</div>
				</div>
			</fieldset>
			<fieldset>
				<div id="colchooser" class="pull-right"></div>
				<div class="row">
					<div class="col-sm-12">
						<table class="table table-bordered table-condensed" id="tblData" width1=900px data-scroll-y1="300px" data-selector1="multiple" data-col-chooser="colchooser"> <!--  -->
							<thead><tr>
								<th data-width="100px" data-name="code" data-class-name="select-checkbox" data-sel-exclude=true>Code</th>
								<th data-width="300px" data-name="name">Name</th>
								<th data-width="200px" data-name="city">City</th>
								<th data-width="100px" data-name="document">Document</th>
								<th data-width="100px" data-name="dmy1" data-sel-exclude=true>Actions</th>
								<th data-name="dmy2">Icon</th>
							</tr></thead>
						</table>
					</div>
				</div>
			</fieldset>
		</div>
		
		<div class="xform" style="display:none" id="frmMain">
			<!-- <header>Locations</header> -->

			<fieldset>
				<div class="row">
					<div class="col-sm-2"><section><label for="code" class="label">Code:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="code" placeholder="Code">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="name" class="label">Name:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="name" placeholder="Name">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="city" class="label">City:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="city"><option value="">Select City</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="document" class="label">Photo:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="hidden" id="document" placeholder="Document" data-role="xuploadfield" data-inline="false" data-file-type="LOCATIONDOCUMENT">
						<div class="input-group">
							<span class="upl-info"></span>
							<span class="upl-uploading"><span class="fa fa-cog fa-spin"></span></span>
							<span class="input-group-btn"><button type="button" class="upl-btn-upload btn btn-sm btn-success"><span class="fa fa-upload"></span></button></span>
							<span class="input-group-btn"><button type="button" class="upl-btn-clear btn btn-sm btn-default"><span class="fa fa-remove"></span></button></span>
						</div>
						<b class="tooltip tooltip-top-right"></b>
						</section>
						<section class="view"></section>
					</div>
				</div>
				
				
			</fieldset>
			<footer>
				<div class="btn-group pull-right">
					<button type="button" class="btn btn-primary" id=btnSave><span class="fa fa-save"></span> Save</button>
					<button type="button" class="btn btn-primary" id=btnEdit><span class="fa fa-pencil"></span> Edit</button>
					<button type="button" class="btn btn-close" id=btnClose><span class="fa fa-close"></span> Close</button>
				</div>
			</footer>
		</div>
	</div>

	<%@ include file="footer.jsp" %>
	<script src="../js/datatables.js"></script>
	<script type="text/javascript">
		var crudLocation$ = null,crudLocation;
		$(document).ready(function() {
			var lFormConfig = <%=BeanMetaFactory.getInstance().getBeanMeta(LocationBean.class).getJsonConfig()%>;
			var lConfig = {
					resource: "location",
					autoRefresh: true,
					multipart:true,
					tableConfig: {
						lengthChange:true// enable page size drop down
						,lengthMenu: [[5, 25, 50, -1], [5, 25, 50, "All"]]// page size drop down values
						,pageLength:5
						//,info:false // hide showing x of x at left bottom
						//,ordering:false // disable sorting by clicking on column header
						//,paging:false // disable paging
						//,searching:true // enable search filter on top right
						//,stateSave:true
						//,stateDuration:0
						,responsive: true
						,scrollX1:false
						,select: {
							style:'os', // datatable implementation : single (default), os, multiple etc
							allMethod: 'all', // none/all/page(default) for "no select all checkbox"/"select all across page"/"select all only in page"
							clearSelectionOnPaging: true // default true. Clear selection on change of page
						}// enables multi selection of rows with ctrl and shift alt-keys
						,fixedHeader: true // useful when scrollY is not defined
						,createdRow:function( row, data, dataIndex ) { // callback function. Use if for row formatting
							$(row).addClass('row'+data.city);
						}
						,dom: 'Bltip'
						,columnDefs: [ {
					        "targets": -2,
					        "render": function ( data, type, row ) {
					        	var lHtml = '<div class="btn-group">'
									+'<button type="button" class="btn btn-info btn-xs form-action-handler" data-action="modify"><span class="fa fa-pencil"></span></button>'
									+'<button type="button" class="btn btn-danger btn-xs form-action-handler" data-action="remove"><span class="fa fa-minus"></span></button>'
									+'<button type="button" class="btn btn-default btn-xs form-action-handler" data-action="dummy"><span class="fa fa-file-o"></span></button>'
									+'<button type="button" class="btn btn-default btn-xs form-action-handler" data-action="view"><span class="fa fa-eye"></span></button></div>'
			                    return lHtml;
			                },
					    },
					    {
					        "targets": -1,
					        "render": function ( data, type, row ) {
			                    return '<span class="fa fa-gear"></span>';
			                },
					    } 
						],
						formActionHandler:function(pEvent, pData, pAction) {
					    	if (pAction == 'dummy') {
					    		oldAlert(pAction + ":" + JSON.stringify(pData));
					    		return false;
					    	}
					    	return true;
					    }
					},
					dataDownloadHandler : function(pEvent) {
						if (crudLocation.options.resource) {
							var lFilter = crudLocation.options.searchForm.getValue(true);
							if (crudLocation.preSearchHandler && !crudLocation.preSearchHandler(lFilter))
								return;
							if (crudLocation.options.tableConfig.columnNames)
								lFilter.columnNames = crudLocation.options.tableConfig.columnNames;
							downloadServerFile(crudLocation.options.resource+'/downloadnew/'+$(this).data('type'),crudLocation.options.btnDataDownloader$,'POST',JSON.stringify(lFilter));
						}
					},
<%
if (lNewBool) {
%>					new: true,
<%
} else if (lModify != null) {
%>					modify: <%=lModify%>,
<%
}
%>			};
			lConfig = $.extend(lConfig, lFormConfig);
			crudLocation$ = $('#contLocation').xcrudwrapper(lConfig);
			crudLocation = crudLocation$.data('xcrudwrapper');
			$('#btnTest').on('click',function() {
				var lRowObjs = crudLocation.getSelectedRowsData();
				alert(JSON.stringify(lRowObjs));
			});
			
		});
		
	</script>


</body>
</html>