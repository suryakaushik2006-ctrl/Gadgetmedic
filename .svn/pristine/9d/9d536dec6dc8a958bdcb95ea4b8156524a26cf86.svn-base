<!DOCTYPE html>
<%@page import="com.xlx.commonn.CommonAppConstants"%>
<%@page import="com.xlx.commonn.bean.LoginSessionBean"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<html>
    <head>
        <title>Login Session</title>
        <%@include file="includes.jsp" %>
        <link href="../css/datatables.css" rel="stylesheet"/>
        <link href="../css/bootstrap-datetimepicker.css" rel="stylesheet">
        <!-- <link href="../css/bootstrap-duallistbox.css" rel="stylesheet"/> -->
    </head>
    <body class="skin-blue">
    <jsp:include page="header.jsp">
    	<jsp:param name="title" value="Login Sessions" />
    	<jsp:param name="desc" value="" />
    </jsp:include>

	<div class="container" id="contLoginSession">		
		<div class="xform" style="display:none" id="frmSearch">
			<!-- <header>Login Session</header> -->

			<fieldset>
				<div class="row">
					<div class="col-sm-2"><section><label for="domain" class="label">Entity Code:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<input type="text" id="domain" placeholder="Entity Code">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
					<div class="col-sm-2"><section><label for="loginId" class="label">Login Id:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<input type="text" id="loginId" placeholder="Login Id">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
					<div class="col-sm-2"><section><label for="status" class="label">Status:</label></section></div>
					<div class="col-sm-2">
						<section class="select">
						<select id="status"><option value="">Select Status</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="filterFromDate" class="label">From Date:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<i class="icon-append fa fa-clock-o"></i>
						<input type="text" id="filterFromDate" placeholder="From Date" data-role="datetimepicker">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
					<div class="col-sm-2"><section><label for="filterToDate" class="label">To Date:</label></section></div>
					<div class="col-sm-2">
						<section class="input">
						<i class="icon-append fa fa-clock-o"></i>
						<input type="text" id="filterToDate" placeholder="To Date" data-role="datetimepicker">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
				</div>
			</fieldset>
			<fieldset>
				<div class="row">
					<div class="col-sm-12">
						<div class="btn-group pull-right">
							<button type="button" class="btn btn-primary" id=btnSearch><span class="fa fa-search"></span> Search</button>
						</div>
					</div>
				</div>
			</fieldset>
			<fieldset>
				<div class="row">
					<div class="col-sm-12">

						<table class="table table-bordered table-condensed" id="tblData" data-scroll-y="300px">
							<thead><tr>
								<th data-visible="false" data-name="id">Id</th>
								<th data-width="100px" data-name="domain">Entity Code</th>
								<th data-width="100px" data-name="loginId">Login</th>
								<th data-width="100px" data-name="status">Status</th>
								<th data-width="100px" data-name="reason">Reason</th>
								<th data-width="100px" data-name="details">Details</th>
								<th data-width="100px" data-name="recordCreateTime">Login Time</th>
								<th data-width="100px" data-name="recordUpdateTime">Logout Time</th>
							</tr></thead>
						</table>
					</div>
				</div>
			</fieldset>
		</div>
		
		<div class="xform" style="display:none" id="frmMain">
		</div>
	</div>

    <%@ include file="footer.jsp" %>
    <script src="../js/datatables.js"></script>
	<script src="../js/bootstrap-datetimepicker.js"></script>
	<script type="text/javascript">
		var crudLoginSession$ = null;
		$(document).ready(function() {
			var lFormConfig = <%=BeanMetaFactory.getInstance().getBeanMeta(LoginSessionBean.class).getJsonConfig()%>;
			var lConfig = {
					resource: "loginsession"
			};
			lConfig = $.extend(lConfig, lFormConfig);
			crudLoginSession$ = $('#contLoginSession').xcrudwrapper(lConfig);
		});
		
	</script>


</body>
</html>