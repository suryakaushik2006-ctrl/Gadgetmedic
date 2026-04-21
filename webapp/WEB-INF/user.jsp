<!DOCTYPE html>
<%@page import="com.xlx.samplen.AppConstants"%>
<%@page import="com.xlx.commonn.CommonAppConstants"%>
<%@page import="com.xlx.samplen.user.bean.AppUserBean"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<html lang="en">
  <head>
	<title>User</title>
        <%@include file="includes.jsp" %>
        <link href="../css/datatables.css" rel="stylesheet"/>
    </head>
    <body class="skin-blue">
    <jsp:include page="header.jsp">
    	<jsp:param name="title" value="User" />
    	<jsp:param name="desc" value="Manage" />
    </jsp:include>

	<div id="contAppUser">		
	<!-- frmSearch -->
		<div class="xform" id="frmSearch">
			<fieldset>
				<div class="row">
					<div class="col-sm-2 state-E"><section><label for="domain" class="label">Entity Code:</label></section></div>
					<div class="col-sm-4 state-E">
						<section class="input">
						<input type="text" id="domain" placeholder="Entity Code">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
					<div class="col-sm-2"><section><label for="loginId" class="label">Login Id:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="loginId" placeholder="Login Id" class="form-control">
						<b class="tooltip tooltip-top-right"></b></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="status" class="label">Status:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="status" class="form-control"><option value="">Select Status</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
					</div>
					<div class="col-sm-2"><section><label for="type" class="label">User Type:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="type" class="form-control"><option value="">Select User Type</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
					</div>
				</div>
			</fieldset>
			<fieldset>
				<div class="row">
					<div class="col-sm-12">
						<div class="btn-group pull-right">
							<button type="button" class="btn btn-primary" id=btnSearch><span class="fa fa-search"></span> Search</button>
							<button type="button" class="btn btn-default" id=btnDownload><span class="fa fa-download"></span> Download</button>
							<button type="button" class="btn btn-default" id=btnView><span class="fa fa-eye"></span> View</button>
							<button type="button" class="btn btn-default secure" data-seckey="user-manage" id=btnNew><span class="fa fa-plus"></span> New</button>
							<button type="button" class="btn btn-default secure" data-seckey="user-manage" id=btnModify><span class="fa fa-pencil"></span> Modify</button>
							<button type="button" class="btn btn-default secure" data-seckey="user-manage" id=btnReset2FA><span class="fa fa-gear"></span> Reset 2FA</button>
							<button type="button" class="btn btn-default secure" data-seckey="user-manage" id=btnResetPass><span class="fa fa-gear"></span> Reset Password</button>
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
								<th data-width="60px" data-name="domain">Entity Code</th>
								<th data-width="60px" data-name="loginId">Login Id</th>
								<th data-width="60px" data-name="status">Status</th>
								<th data-width="60px" data-name="type">User Type</th>
								<th data-width="135px" data-name="name">Name</th>
								<th data-width="140px" data-name="email">Email</th>
								<th data-width="120px" data-name="mobile">Mobile</th>
								<th data-width="80px" data-name="telephone">Telephone</th>
							</tr></thead>
						</table>
					</div>
				</div>
			</fieldset>
		</div>
		
		<div class="xform" style="display:none" id="frmMain">
			<fieldset>
				<div class="row state-E">
					<div class="col-sm-2"><section><label for="domain" class="label">Entity Code:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="domain" placeholder="Entity Code">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="loginId" class="label">Login Id:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="loginId" placeholder="Login Id">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="password1" class="label">Password:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="password" id="password1" placeholder="Password">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="type" class="label">User Type:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="type" class="form-control" onChange="javascript:populateRoles(null)"><option value="">Select User Type</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="status" class="label">Status:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="status" class="form-control"><option value="">Select Status</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="salutation" class="label">Salutation:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="salutation" class="form-control"><option value="">Select Salutation</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="firstName" class="label">First Name:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="firstName" placeholder="First Name">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="middleName" class="label">Middle Name:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="middleName" placeholder="Middle Name">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="lastName" class="label">Last Name:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="lastName" placeholder="Last Name">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="email" class="label">Email:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="email" placeholder="Email">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="mobile" class="label">Mobile:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="mobile" placeholder="Mobile">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="telephone" class="label">Telephone:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="telephone" placeholder="Telephone">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="rmIdList" class="label">Roles :</label></section></div>
					<div class="col-sm-8">
						<section class="select">
						<select id="rmIdList" multiple="multiple" data-role="bootstrapDualListbox"></select>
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
   	<script src="../js/jquery.bootstrap-duallistbox.js"></script>
	<script type="text/javascript">
		var crudAppUser$ = null,crudAppUser = null,mainForm;
		$(document).ready(function() {
			var lFormConfig = <%=BeanMetaFactory.getInstance().getBeanMeta(AppUserBean.class).getJsonConfig()%>;
			var lConfig = {
					resource: "user",
					autoRefresh: true,
					postNewHandler: function(pEvent) {
						prepareForm(null);
			        	return true;
					},
					postModifyHandler: function(pData) {
						prepareForm(pData);
						return true;
					}
			};
			lConfig = $.extend(lConfig, lFormConfig);
			crudAppUser$ = $('#contAppUser').xcrudwrapper(lConfig);
			crudAppUser = crudAppUser$.data('xcrudwrapper');
			mainForm = crudAppUser.options.mainForm;
			$('#btnReset2FA').on('click', function(){
				var lSelected = crudAppUser.getSelectedRow().data();
				if (lSelected == null) {
					alert("Please select a row");
					return;
				}
				confirm("Reset 2FA Settings for selected user " + lSelected.domain + "-" + lSelected.loginId, null, null, function(pYes){
					if (!pYes) return;
					$('#btnReset2FA').prop('disabled',true);
					$.ajax( {
			            url: 'user/reset2FA/'+lSelected.id,
			            type: "GET",
			            success: function( pObj, pStatus, pXhr) {
			            	alert("2FA security settings cleared.");
			            },
			        	error: errorHandler,
						complete: function() {
							$('#btnReset2FA').prop('disabled',false);
						}
			        });		
				});
			});
			
			$('#btnResetPass').on('click', function(){
				var lSelected = crudAppUser.getSelectedRow().data();
				if (lSelected == null) {
					alert("Please select a row");
					return;
				}
				prompt("Please optionally enter new password for user " + lSelected.domain + "-" + lSelected.loginId, 'Reset Password', function(pVal){
					$('#btnResetPass').prop('disabled',true);
					$.ajax( {
			            url: 'user/resetpass/'+lSelected.id+'?pass='+(pVal?pVal:''),
			            type: "GET",
			            success: function( pObj, pStatus, pXhr) {
			            	alert("Password reset successfully.");
			            },
			        	error: errorHandler,
						complete: function() {
							$('#btnResetPass').prop('disabled',false);
						}
			        });		
				});
			});
		});
		
		function prepareForm(pData) {
			if (loginData.domain != '<%=AppConstants.DOMAIN_PLATFORM%>') {
				mainForm.getField('domain').setValue(loginData.domain);
			}
			populateRoles(pData==null?null:pData.rmIdList);
		}
		
		function populateRoles(pVal) {
			var lDomain = mainForm.getField('domain').getValue();
			var lType = mainForm.getField('type').getValue();
			var lFldRoles = mainForm.getField('rmIdList');
			if ((lDomain!=null) && (lType!=null)) {
				lFldRoles.options.dataSetType = 'RESOURCE';
				lFldRoles.options.dataSetValues = 'user/roles?domain='+lDomain+'&type='+lType;
				lFldRoles.init();
				if (pVal) lFldRoles.setValue(pVal);
			} else {
				lFldRoles.options.dataSetValues = [];
				lFldRoles.init();
			}
		}

	</script>

</body>
</html>