
<!DOCTYPE html>
<%@page import="com.xlx.commonn.CommonAppConstants"%>
<%@page import="com.xlx.samplen.ajaytest.bean.TestBean"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<%
Boolean lNew = (Boolean)request.getAttribute(CommonAppConstants.PARAM_NEW);
boolean lNewBool = (lNew != null) && lNew.booleanValue();
String lModify = (String)request.getAttribute(CommonAppConstants.PARAM_MODIFY);
%>
<html>
	<head>
		<title>Tester's</title>
		<%@include file="includes.jsp" %>
		<link href="../css/datatables.css" rel="stylesheet"/>
	</head>
	<body class="skin-blue">

<!-- Not known part -->

	<jsp:include page="header.jsp">
		<jsp:param name="title" value="Tester's" />
		<jsp:param name="desc" value="" />
	</jsp:include>

<!-- / Not known part -->

	<div class="container" id="contTest" >	<!-- main div tag represent full body view -->

		<div class="xform" style="display:none" id="frmSearch"><!-- main-sub div tag -->
			<!-- <header>Tester's</header> -->
			

			<fieldset>
				<div class="row">
					<div class="col-sm-2"><section><label for="fname" class="label">First Name 1:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<input type="text" id="fname" placeholder="First Name">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
				</div>
			</fieldset>
			
			<fieldset>
				<div class="row">
					<div class="col-sm-12">
						<div class="btn-group pull-right">
							<button type="button" class="btn btn-primary" id=btnSearch><span class="fa fa-search"></span> Search 2</button>
							<button type="button" class="btn btn-default" id=btnFilter><span class="fa fa-filter"></span> Filter 2</button>
							<button type="button" class="btn btn-default" id=btnNew><span class="fa fa-plus"></span> New2</button>
							<button type="button" class="btn btn-default data-downloader" data-type="excel"><span class="fa fa-file-excel-o"></span> Download 2</button>
							<button type="button" class="btn btn-default data-downloader" data-type="csv"><span class="fa fa fa-file-text-o"></span> Download Csv 2</button>
							<button type="button" class="btn btn-default" id=btnUploadData><span class="fa fa-upload"></span> Upload 2</button>
							<button type="button" class="btn btn-default" id=btnModify><span class="fa fa-pencil"></span> Modify 2</button>
							<button type="button" class="btn btn-default" id=btnView><span class="fa fa-eye"></span> View 2</button>
							<button type="button" class="btn btn-default" id=btnRemove><span class="fa fa-minus"></span> Remove 2</button>
						</div>
					</div>
				</div>
			</fieldset>
			<fieldset>
				<div class="row">
					<div class="col-sm-12">


						<table class="table table-bordered table-condensed" id="tblData" width="100px" data-scroll-y="300px">
							<thead><tr>
								<th data-visible="false" data-name="id">Id</th>
								<th data-width="100px" data-name="fname">First Name3</th>
							</tr></thead>
						</table>

					</div>
				</div>
			</fieldset>
		</div>
		
		<div class="xform" style="display:none" id="frmMain">
			<!-- <header>Tester's</header> -->

			<fieldset>
				<div class="row">
					<div class="col-sm-2"><section><label for="fname" class="label">First Name:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="fname" placeholder="First Name">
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

	<script type="text/javascript">
		var crudTest$ = null;
		$(document).ready(function() {
			var lFormConfig = <%=BeanMetaFactory.getInstance().getBeanMeta(TestBean.class).getJsonConfig()%>;
			var lConfig = {
					resource: "tester",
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
			crudTest$ = $('#contTest').xcrudwrapper(lConfig);
			
		});
		
	</script>


</body>
</html>