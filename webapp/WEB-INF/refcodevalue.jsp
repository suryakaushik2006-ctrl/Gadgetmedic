<!DOCTYPE html>
<%@page import="com.xlx.common.registry.bean.RefCodeValuesBean"%>
<%@page import="com.xlx.commonn.bean.BeanMeta"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<html>
    <head>
        <title>TREDS | Reference Codes</title>
        <%@include file="includes.jsp" %>
        <link href="../css/datatables.css" rel="stylesheet"/>
        <link href="../css/dataTables.bootstrap.css" rel="stylesheet">
    </head>
    <body class="skin-blue">
    <jsp:include page="header.jsp">
    	<jsp:param name="title" value="Reference Codes" />
    	<jsp:param name="desc" value="" />
    </jsp:include>

	<div class="content" id="contRefCodeValues">
<!-- frmSearch -->
		<div class="xform box box-danger" id="frmSearch">
						<fieldset>
				<div class="row">
					<div class="col-sm-2"><section><label for="code" class="label">Code:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="RECId" class="form-control"><option value="">Select Reference Code</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
					</div>
				</div>
			</fieldset>
			<fieldset>
				<div class="row">
					<div class="col-sm-12">
						<div class="btn-group pull-right">
							<button type="button" class="btn btn-primary" id=btnSearch><span class="fa fa-search"></span> Search</button>
							<button type="button" class="btn btn-default" id=btnNew><span class="fa fa-plus"></span> New</button>
							<button type="button" class="btn btn-default" id=btnModify><span class="fa fa-pencil"></span> Modify</button>
							<button type="button" class="btn btn-default" id=btnRemove><span class="fa fa-minus"></span> Remove</button>
							<button type="button" class="btn btn-default" id=btnReload><span class="fa fa-refresh"></span> Reload Cache</button>
						</div>
					</div>
				</div>
			</fieldset>
			<fieldset>
			<div class="row">
				<div class="col-sm-12">

					<table class="table table-bordered " id="tblData" data-scroll-y="300px">
						<thead><tr>
							<th data-visible="false" data-name="id">Id</th>
							<th data-width="60px" data-name="seqNo">Sequence No</th>
							<th data-width="200px" data-name="value">Value</th>
							<th data-width="400px" data-name="desc">Description</th>
						</tr></thead>
					</table>
				</div>
			</div>
			</fieldset>
		</div>
		<!-- frmSearch -->
		
		<!-- frmMain -->
    	<div class="xform box box-danger" id="frmMain">
			<fieldset>
				<div class="row">
					<div class="col-sm-2"><section><label for="code" class="label">Code:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="RECId"><option value="">Select Reference Code</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="code" class="label">Sequence No:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="seqNo" placeholder="Sequence No">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="code" class="label">Value:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="value" placeholder="Value">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="code" class="label">Description:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="desc" placeholder="Description">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
			</fieldset>
			<footer>
				<div class="btn-group pull-right">
					<button type="button" class="btn btn-primary" id=btnSave><span class="fa fa-save"></span> Save</button>
					<button type="button" class="btn btn-close" id=btnClose><span class="fa fa-close"></span> Close</button>
				</div>
			</footer>
    	</div>
    	<!-- frmMain -->
	</div>
   	<%@include file="footer.jsp" %>
   	<script src="../js/datatables.js"></script>
	<script type="text/javascript">
	var crudRefCodeValues$ = null;
	$(document).ready(function() {
		var lFormConfig = <%=BeanMetaFactory.getInstance().getBeanMeta(RefCodeValuesBean.class).getJsonConfig()%>;
		var lConfig = {
				resource: "refcodevalue"
		};
		lConfig = $.extend(lConfig, lFormConfig);
		crudRefCodeValues$ = $('#contRefCodeValues').xcrudwrapper(lConfig);
		//crudRefCodeValues$.data('xcrudwrapper').options.autoRefresh=true;
		$('#btnReload').on('click', function() {
			confirm('You are about to reload refcodes cache. Are you sure?','Confirmation','Yes',function(pYes) {
				if (pYes) {
					$.ajax( {
			            url: 'refcodevalue/reload',
			            type: 'GET',
			            success: function( pObj, pStatus, pXhr) {
			            	alert("RefCodes Cache reloaded successfully");
			            },
			        	error: errorHandler
			        });					
				}
			});
		});
	});
	

	</script>
   	
    </body>
</html>