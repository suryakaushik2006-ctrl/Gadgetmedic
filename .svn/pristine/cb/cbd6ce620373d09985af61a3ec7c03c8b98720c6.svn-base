
<!DOCTYPE html>
<%@page import="com.xlx.commonn.CommonAppConstants"%>
<%@page import="com.xlx.samplen.test.bean.CountryMasterBean"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<%
Boolean lNew = (Boolean)request.getAttribute(CommonAppConstants.PARAM_NEW);
boolean lNewBool = (lNew != null) && lNew.booleanValue();
String lModify = (String)request.getAttribute(CommonAppConstants.PARAM_MODIFY);
%>
<html>
	<head>
		<title>Countries</title>
		<%@include file="includes.jsp" %>
		<link href="../css/datatables.css" rel="stylesheet"/>
		<link href="../css/bootstrap-datetimepicker.css" rel="stylesheet"/>
	</head>
	<body class="skin-blue">
	<jsp:include page="header.jsp">
		<jsp:param name="title" value="Countries" />
		<jsp:param name="desc" value="" />
	</jsp:include>

	<div class="container" id="contCountryMaster" >		
		<div class="xform"  id="frmSearch">
			<!-- <header>Countries</header> -->
			

			<fieldset>
				<div class="row">
					<div class="col-sm-2"><section><label for="code" class="label">Code:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<input type="text" id="code" placeholder="Code">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
					<div class="col-sm-2"><section><label for="name" class="label">Name:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<input type="text" id="name" placeholder="Name">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
					<div class="col-sm-2"><section><label for="independenceDate" class="label">Date Of Independence:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<i class="icon-append fa fa-clock-o"></i>
						<input type="text" id="independenceDate" placeholder="Date Of Independence" data-role="datetimepicker">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="economyStatus" class="label">Economy Status:</label></section></div>
					<div class="col-sm-2">
						<section class="select">
						<select id="economyStatus"><option value="">Select Economy Status</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
					</div>
				</div>
			</fieldset>
			
			<fieldset>
				<div class="row">
					<div class="col-sm-12">
						<div class="btn-group pull-left">
						<button type="button" class="btn btn-default" onClick="javascript:commonCsvUploader()"><span class="fa fa-upload"></span> Upload Common</button>
						</div>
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

						<div id="divTemplateTableData" data-template-id="tplCountryMaster">
							<div>

								<table class="table table-bordered table-condensed" width="500px">
									<thead><tr>
										<th style="width:100px"  data-name="code">Code</th>
										<th style="width:100px"  data-name="name">Name</th>
										<th style="width:100px"  data-name="independenceDate">Date Of Independence</th>
										<th style="width:100px"  data-name="economyStatus">Economy Status</th><th style="width:100px"> </th>
									</tr></thead>
								<tbody id="elemTable"></tbody>
								<tfoot><tr>
									<td colspan="4"> </td>
									<td><button type="button" class="btn btn-info btn-xs form-action-handler nonView" data-action="new"><span class="fa fa-plus"></span> New</button></td>
								</tr></tfoot>
								</table>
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

					</div>
				</div>
			</fieldset>
		</div>
		
		<div class="xform" style="display:none" id="frmMain">
			<!-- <header>Countries</header> -->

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
					<div class="col-sm-2"><section><label for="independenceDate" class="label">Date Of Independence:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<i class="icon-append fa fa-clock-o"></i>
						<input type="text" id="independenceDate" placeholder="Date Of Independence" data-role="datetimepicker">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="economyStatus" class="label">Economy Status:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="economyStatus"><option value="">Select Economy Status</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
				</div>
			</fieldset>
			<fieldset id="stateList" data-inline-form="true">
				<div  id="stateList-frmSearch">
					<div class="row">
						<div class="col-sm-12">
							<div class="btn-group nonView">
								<button class="btn btn-default" id="stateList-btnNew"><span class="fa fa-plus"></span></button>
								<button class="btn btn-default" id="stateList-btnModify"><span class="fa fa-pencil"></span></button>
								<button class="btn btn-default" id="stateList-btnRemove"><span class="fa fa-minus"></span></button>
							</div>
						</div>
					</div>
					<div class="row">
						<div class="col-sm-12">
							<div id="stateList-divTemplateTableData" data-template-id="tplStateList"><div>
								<table class="table table-bordered table-condensed" width="700px">
									<thead><tr>
										<th style="width:100px"  data-name="countryCode">CountryCode</th>
										<th style="width:100px"  data-name="stateCode">StateCode</th>
										<th style="width:100px"  data-name="name">Name</th>
										<th style="width:100px"  data-name="formationDate">Date Of Formation</th>
										<th style="width:100px"  data-name="gdp">GDP (Crores)</th>
										<th style="width:100px"  data-name="size">Size</th><th style="width:100px"> </th>
									</tr></thead>
								<tbody id="elemTable"></tbody>
								<tfoot><tr>
									<td colspan="6"> </td>
									<td><button type="button" class="btn btn-info btn-xs form-action-handler nonView" data-action="new"><span class="fa fa-plus"></span> New</button></td>
								</tr></tfoot>
								</table>
							</div></div>
						</div>
					</div>
				</div>
					<table id="stateList-frmMain" style="display:none"><tr class="xform tpl-row">
						<td>
							<section class="input">
							<input type="text" id="stateList-countryCode" placeholder="CountryCode">
							<b class="tooltip tooltip-top-right"></b></section>
						</td>
						<td>
							<section class="input">
							<input type="text" id="stateList-stateCode" placeholder="StateCode">
							<b class="tooltip tooltip-top-right"></b></section>
						</td>
						<td>
							<section class="input">
							<input type="text" id="stateList-name" placeholder="Name">
							<b class="tooltip tooltip-top-right"></b></section>
						</td>
						<td>
							<section class="input">
							<i class="icon-append fa fa-clock-o"></i>
							<input type="text" id="stateList-formationDate" placeholder="Date Of Formation" data-role="datetimepicker">
							<b class="tooltip tooltip-top-right"></b></section>
						</td>
						<td>
							<section class="input">
							<input type="text" id="stateList-gdp" placeholder="GDP (Crores)">
							<b class="tooltip tooltip-top-right"></b></section>
						</td>
						<td>
							<section class="select">
							<select id="stateList-size"><option value="">Select Size</option></select>
							<b class="tooltip tooltip-top-right"></b><i></i></section>
						</td>
						<td><div class="btn-group">
							<button class="btn btn-primary btn-xs" id="stateList-btnSave"><span class="fa fa-save"></span> Save</button>
							<button class="btn btn-close btn-xs" id="stateList-btnClose"><span class="fa fa-close"></span> Close</button>
						</div></td>
					</tr></table>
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
	<script src="../js/bootstrap-datetimepicker.js"></script>

	<script src="../js/jquery.xtemplatetable.js"></script>

	<script id="tplCountryMaster" type="text/x-handlebars-template">{{#each this}}
	<tr class="tpl-row">
		<td>{{code}}</td>
		<td>{{name}}</td>
		<td>{{#formatDate}}{{independenceDate}}{{/formatDate}}</td>
		<td>{{economyStatus}}</td>
		<td><div class="btn-group">
			<button type="button" class="btn btn-info btn-xs form-action-handler nonView" data-action="modify" data-selected='["{{code}}"]' data-selected-idx='{{@index}}'><span class="fa fa-pencil"></span> Modify</button>
			<button type="button" class="btn btn-danger btn-xs form-action-handler nonView" data-action="remove" data-selected='[["{{code}}"]]' data-selected-idx='{{@index}}'><span class="fa fa-minus"></span> Remove</button>
			<button type="button" class="btn btn-default btn-xs form-action-handler" data-action="view" data-selected='[["{{code}}"]]' data-selected-idx='{{@index}}'><span class="fa fa-eye"></span> View</button>
	</div></td></tr>{{/each}}
	</script>

	<script id="tplStateList" type="text/x-handlebars-template">{{#each this}}
	<tr class="tpl-row">
		<td>{{countryCode}}</td>
		<td>{{stateCode}}</td>
		<td>{{name}}</td>
		<td>{{#formatDate}}{{formationDate}}{{/formatDate}}</td>
		<td>{{#formatDec}}{{gdp}}{{/formatDec}}</td>
		<td>{{size}}</td>
		<td><div class="btn-group">
			<button type="button" class="btn btn-info btn-xs form-action-handler nonView" data-action="modify" data-selected='["{{countryCode}},{{stateCode}}"]' data-selected-idx='{{@index}}'><span class="fa fa-pencil"></span> Modify</button>
			<button type="button" class="btn btn-danger btn-xs form-action-handler nonView" data-action="remove" data-selected='[["{{countryCode}},{{stateCode}}"]]' data-selected-idx='{{@index}}'><span class="fa fa-minus"></span> Remove</button>
	</div></td></tr>{{/each}}
	</script>

	<script type="text/javascript">
		var crudCountryMaster$ = null;
		$(document).ready(function() {
			var lFormConfig = <%=BeanMetaFactory.getInstance().getBeanMeta(CountryMasterBean.class).getJsonConfig()%>;
			var lConfig = {
					resource: "country",
					autoRefresh: true,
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
			crudCountryMaster$ = $('#contCountryMaster').xcrudwrapper(lConfig);
		});
		
		function commonCsvUploader() {
			showRemotePage('upload?url=commoncsv&more=1', null, false);
		}
	</script>


</body>
</html>