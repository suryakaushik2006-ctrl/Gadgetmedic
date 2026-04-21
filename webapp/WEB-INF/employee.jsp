
<!DOCTYPE html>
<%@page import="com.xlx.commonn.CommonAppConstants"%>
<%@page import="com.xlx.samplen.test.bean.EmployeeBean"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<%
Boolean lNew = (Boolean)request.getAttribute(CommonAppConstants.PARAM_NEW);
boolean lNewBool = (lNew != null) && lNew.booleanValue();
String lModify = (String)request.getAttribute(CommonAppConstants.PARAM_MODIFY);
%>
<html>
	<head>
		<title>Employee</title>
		<%@include file="includes.jsp" %>
		<link href="../css/datatables.css" rel="stylesheet"/>
		<link href="../css/bootstrap-datetimepicker.css" rel="stylesheet"/>
	</head>
	<body class="skin-blue">
	<jsp:include page="header.jsp">
		<jsp:param name="title" value="Employee" />
		<jsp:param name="desc" value="" />
	</jsp:include>

	<div class="container" id="contEmployee" >		
		<div class="xform" style="display:none" id="frmSearch">
			<!-- <header>Employee</header> -->
			

			<fieldset>
				<div class="row">
					<div class="col-sm-2"><section><label for="firstName" class="label">First Name:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<input type="text" id="firstName" placeholder="First Name">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
					<div class="col-sm-2"><section><label for="middleName" class="label">Middle Name:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<input type="text" id="middleName" placeholder="Middle Name">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
					<div class="col-sm-2"><section><label for="lastName" class="label">Last Name:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<input type="text" id="lastName" placeholder="Last Name">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="emailId" class="label">Email:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<input type="text" id="emailId" placeholder="Email">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
					<div class="col-sm-2"><section><label for="panNumber" class="label">PanCard:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<input type="text" id="panNumber" placeholder="PanCard">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
					<div class="col-sm-2"><section><label for="education" class="label">Education:</label></section></div>
					<div class="col-sm-2">
						<section class="select">
						<select id="education"><option value="">Select Education</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="dateOfBirth" class="label">Date of Birth:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<i class="icon-append fa fa-clock-o"></i>
						<input type="text" id="dateOfBirth" placeholder="Date of Birth" data-role="datetimepicker">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
				</div>
			</fieldset>
			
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


						<table class="table table-bordered table-condensed" id="tblData" width="700px" data-scroll-y="300px">
							<thead><tr>
								<th data-visible="false" data-name="id">Id</th>
								<th data-width="100px" data-name="firstName">First Name</th>
								<th data-width="100px" data-name="middleName">Middle Name</th>
								<th data-width="100px" data-name="lastName">Last Name</th>
								<th data-width="100px" data-name="emailId">Email</th>
								<th data-width="100px" data-name="panNumber">PanCard</th>
								<th data-width="100px" data-name="education">Education</th>
								<th data-width="100px" data-name="dateOfBirth">Date of Birth</th>
							</tr></thead>
						</table>

					</div>
				</div>
			</fieldset>
		</div>
		
		<div class="xform" style="display:none" id="frmMain">
			<!-- <header>Employee</header> -->

			<fieldset>
				<div class="row">
					<div class="col-sm-2"><section><label for="firstName" class="label">First Name:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="firstName" placeholder="First Name">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="middleName" class="label">Middle Name:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="middleName" placeholder="Middle Name">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="lastName" class="label">Last Name:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="lastName" placeholder="Last Name">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="emailId" class="label">Email:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="emailId" placeholder="Email">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="panNumber" class="label">PanCard:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="panNumber" placeholder="PanCard">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="education" class="label">Education:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="education"><option value="">Select Education</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="dateOfBirth" class="label">Date of Birth:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<i class="icon-append fa fa-clock-o"></i>
						<input type="text" id="dateOfBirth" placeholder="Date of Birth" data-role="datetimepicker">
						<b class="tooltip tooltip-top-right"></b></section>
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
	<script src="../js/bootstrap-datetimepicker.js"></script>

	<script type="text/javascript">
		var crudEmployee$ = null;
		$(document).ready(function() {
			var lFormConfig = <%=BeanMetaFactory.getInstance().getBeanMeta(EmployeeBean.class).getJsonConfig()%>;
			var lConfig = {
					resource: "employee",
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
			crudEmployee$ = $('#contEmployee').xcrudwrapper(lConfig);
		});
		
	</script>


</body>
</html>