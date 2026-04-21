<!DOCTYPE html>
<%@page import="com.xlx.commonn.CommonAppConstants"%>
<%@page import="com.xlx.samplen.test.bean.PersonBean"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<%
Boolean lNew = (Boolean)request.getAttribute(CommonAppConstants.PARAM_NEW);
boolean lNewBool = (lNew != null) && lNew.booleanValue();
String lModify = (String)request.getAttribute(CommonAppConstants.PARAM_MODIFY);
%>
<html>
	<head>
		<title>Persons</title>
		<%@include file="includes.jsp" %>
		<link href="../css/datatables.css" rel="stylesheet"/>
		<link href="../css/bootstrap-datetimepicker.css" rel="stylesheet"/>
		<link href="../css/bootstrap-multiselect.css" rel="stylesheet"/>
		<link href="../css/select2.css" rel="stylesheet"/>
        <link href="../css/jquery.autocomplete.css" rel="stylesheet">
	</head>
	<body class="skin-blue">
	<jsp:include page="header.jsp">
		<jsp:param name="title" value="Persons" />
		<jsp:param name="desc" value="" />
	</jsp:include>

	<div class="container" id="contPerson">		
		<div class="xform" style="display1:none" id="frmSearch">
			<!-- <header>Persons</header> -->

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
					<div class="col-sm-2"><section><label for="gender" class="label">Gender:</label></section></div>
					<div class="col-sm-2">
						<section class="select">
						<select id="gender"><option value="">Select Gender</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
					</div>
					<div class="col-sm-2"><section><label for="selfEmployed" class="label">Is Self Employed:</label></section></div>
					<div class="col-sm-2">
						<section class="select">
						<select id="selfEmployed"><option value="">Select Is Self Employed</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
					</div>
					<div class="col-sm-2"><section><label for="graduate" class="label">Is Graduate:</label></section></div>
					<div class="col-sm-2">
						<section class="select">
						<select id="graduate"><option value="">Select Is Graduate</option></select>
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
							<button type="button" class="btn btn-default" id=btnDownload><span class="fa fa-download"></span> Download</button>
							<button type="button" class="btn btn-default" id=btnDownloadProfile><span class="fa fa-download"></span> Download Profile</button>
							<button type="button" class="btn btn-default" id=btnUpload><span class="fa fa-upload"></span> Upload</button>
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

						<table class="table table-bordered table-condensed" id="tblData" width="300px" data-scroll-y="300px">
							<thead><tr>
								<th data-visible="false" data-name="id">Id</th>
								<th data-width="100px" data-name="firstName">First Name</th>
								<!-- <th data-width="100px" data-name="salutation">Salutation</th>
								<th data-width="100px" data-name="middleName">Middle Name</th>
								<th data-width="100px" data-name="lastName">Last Name</th>
								<th data-width="100px" data-name="photo">Photo</th>
								<th data-width="100px" data-name="gender">Gender</th>
								<th data-width="100px" data-name="selfEmployed">Is Self Employed</th>
								<th data-width="100px" data-name="graduate">Is Graduate</th>
								<th data-width="100px" data-name="age">Age</th>
								<th data-width="100px" data-name="salary">Salary</th>
								<th data-width="100px" data-name="dateOfBirth">Date of Birth</th>
								<th data-width="100px" data-name="bedTime">Bed Time</th>
								<th data-width="100px" data-name="lastSeen">Last Seen On</th>
								<th data-width="100px" data-name="birthCity">City Of Birth</th>
								<th data-width="100px" data-name="locId">Location</th>
								<th data-width="100px" data-name="locName">Location Name</th>-->
								<th data-width="100px" data-name="mobile">Mobile</th>
							</tr></thead>
						</table>
					</div>
				</div>
			</fieldset>
		</div>
		
		<div class="xform" style="display:none" id="frmMain">
			<!-- <header>Persons</header> -->

			<fieldset>
				<div class="row">
					<div class="col-sm-2"><section><label for="salutation" class="label">Salutation:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="salutation"><option value="">Select Salutation</option></select>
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
					<div class="col-sm-2"><section><label for="gender" class="label">Gender:</label></section></div>
					<div class="col-sm-4">
						<section class="input inline-group"><!-- Remove class="inline-group" to place radio buttons one below the other -->
						<label class="radio"><input type=radio id="gender"><i></i><span></span><b class="tooltip tooltip-top-left"></b></label>
						</section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="photo" class="label">Photo:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="hidden" id="photo" placeholder="Photo" data-role="xuploadfield" data-inline="false" data-file-type="PERSONPHOTO">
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
				<div class="row">
					<div class="col-sm-2"><section><label for="selfEmployed" class="label">Is Self Employed:</label></section></div>
					<div class="col-sm-4">
						<section>
						<label class="toggle"><input type=radio id="selfEmployed"><i></i><span></span><b class="tooltip tooltip-top-left"></b></label>
						</section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="graduate" class="label">Is Graduate:</label></section></div>
					<div class="col-sm-4">
						<section class="input inline-group"><!-- Remove class="inline-group" to place radio buttons one below the other -->
						<label class="toggle"><input type="checkbox" id="graduate"><i></i><span></span><b class="tooltip tooltip-top-left"></b></label>
						</section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="age" class="label">Age:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="age" placeholder="Age">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="salary" class="label">Salary:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="salary" placeholder="Salary">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="remarks" class="label">Remarks:</label></section></div>
					<div class="col-sm-10">
						<section class="textarea">
						<textarea type="text" id="remarks" placeholder="Remarks"></textarea>
						<b class="tooltip tooltip-top-right"></b></section>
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
					<div class="col-sm-2"><section><label for="bedTime" class="label">Bed Time:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<i class="icon-append fa fa-clock-o"></i>
						<input type="text" id="bedTime" placeholder="Bed Time" data-role="datetimepicker">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="lastSeen" class="label">Last Seen On:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<i class="icon-append fa fa-clock-o"></i>
						<input type="text" id="lastSeen" placeholder="Last Seen On" data-role="datetimepicker">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="birthCity" class="label">City Of Birth:</label></section></div>
					<div class="col-sm-4">
						<section class="input select">
						<input type="text" id="birthCity" placeholder="City Of Birth" data-role="xautocompletefield" data-others="false">
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="locId" class="label">Location:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="locId"><option value="">Select Location</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="workLocId" class="label">Work Location:</label></section></div>
					<div class="col-sm-4">
						<section class="select input">
						<div class="input-group">
							<select id="workLocId"  multiple="multiple" data-role="xformlov"></select>
							<div class="input-group-btn"><button class="btn btn-default btn-add" title="Add"><i class="fa fa-plus"></i></button></div>
							<div class="input-group-btn"><button class="btn btn-default btn-removeall" title="Clear"><i class="fa fa-remove"></i></button></div>
							<b class="tooltip tooltip-top-right"></b>
						</div>
						</section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="funLocIdList" class="label">Fun Locations:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<div class="btn-group btn-group-justified">
							<div class="btn-group"><button class="btn btn-default btn-sm btn-add" title="Add"><i class="fa fa-plus"></i> Add</button></div>
							<div class="btn-group"><button class="btn btn-default btn-sm btn-remove" title="Remove"><i class="fa fa-remove"></i> Remove</button></div>
							<div class="btn-group"><button class="btn btn-default btn-sm btn-removeall" title="Clear"><i class="fa fa-remove"></i><i class="fa fa-remove"></i> Clear</button></div>
						</div>
						<select id="funLocIdList"  multiple="multiple" data-role="xformlov" style="height:90px" data-resource="location"></select>
						<b class="tooltip tooltip-top-right"></b>
						</section>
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
					<div class="col-sm-2"><section><label for="emailList" class="label">Email:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<div class="input-group"><input type="text" id="emailList" placeholder="Email">
						<span class="input-group-btn"><button class="btn btn-success" type="button">Add</button></span>
						<b class="tooltip tooltip-top-right"></b></div>
						<div class="value-list"></div>
						</section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="favNumberList" class="label">Favourite Numbers (Single Digit):</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<div class="input-group"><input type="text" id="favNumberList" placeholder="Favourite Numbers (Single Digit)">
						<span class="input-group-btn"><button class="btn btn-success" type="button">Add</button></span>
						<b class="tooltip tooltip-top-right"></b></div>
						<div class="value-list"></div>
						</section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="impDateList" class="label">Important Dates:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<div class="input-group"><i class="icon-append fa fa-clock-o"></i>
						<input type="text" id="impDateList" placeholder="Important Dates" data-role="datetimepicker">
						<span class="input-group-btn"><button class="btn btn-success" type="button">Add</button></span>
						<b class="tooltip tooltip-top-right"></b></div>
						<div class="value-list"></div>
						</section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="favColorList" class="label">Favourite Colors:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<!-- data-tags="true" add this attribute to allow user specific values -->
						<select id="favColorList" multiple="multiple" data-role="select2" style="width:100%"></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="workingDayList" class="label">Working Days:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="workingDayList" multiple="multiple" data-role="bootstrapDualListbox"></select>
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="languageList" class="label">Languages:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="languageList" multiple="multiple" data-role="multiselect"></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="married" class="label">Married:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="married"><option value="">Select Married</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="spouseName" class="label">Spouse Name:</label></section></div>
					<div class="col-sm-4">
						<section class="input">
						<input type="text" id="spouseName" placeholder="Spouse Name">
						<b class="tooltip tooltip-top-right"></b></section>
						<section class="view"></section>
					</div>
				</div>
				<div class="row">
					<div class="col-sm-2"><section><label for="favSport" class="label">Favourite Sport:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="favSport"><option value="">Select Favourite Sport</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
					<div class="col-sm-2"><section><label for="favSportCountry" class="label">Favourite Sport Country:</label></section></div>
					<div class="col-sm-4">
						<section class="select">
						<select id="favSportCountry"><option value="">Select Favourite Sport Country</option></select>
						<b class="tooltip tooltip-top-right"></b><i></i></section>
						<section class="view"></section>
					</div>
				</div>
			</fieldset>
			<fieldset id="hobbyList">
				<div style="display:none" id="hobbyList-frmSearch">
					<div class="row">
						<div class="col-sm-12">
							<div class="btn-group nonView">
								<button type="button" class="btn btn-default" id="hobbyList-btnNew"><span class="fa fa-plus"></span></button>
								<button type="button" class="btn btn-default" id="hobbyList-btnModify"><span class="fa fa-pencil"></span></button>
								<button type="button" class="btn btn-default" id="hobbyList-btnRemove"><span class="fa fa-minus"></span></button>
							</div>
						</div>
					</div>
					<div class="row">
						<div class="col-sm-12">
							
							<table class="table table-bordered table-condensed" id="hobbyList-tblData" width="400px" data-scroll-y="120px">
								<thead><tr>
									<th data-visible="false" data-name="id" data-data="id">Id</th>
									<th data-width="100px" data-name="startDate" data-data="startDate">Start Date</th>
									<th data-width="100px" data-name="endDate" data-data="endDate">End Date</th>
									<th data-width="100px" data-name="desc" data-data="desc">Desc</th>
									<th data-width="100px" data-name="document" data-data="document">Document</th>
									<th data-visible="false" data-name="recordVersion" data-data="recordVersion">RecordVersion</th>
								</tr></thead>
							</table>
						</div>
					</div>
				</div>
				<div class="modal fade" tabindex=-1><div class="modal-dialog modal-xl"><div class="modal-content"><div class="modal-body"><div class="container">
				<div id="hobbyList-frmMain" class="xform">
					<header>Person Hobbies</header>
						<fieldset>
							<div class="row">
								<div class="col-sm-2"><section><label for="hobbyList-startDate" class="label">Start Date:</label></section></div>
								<div class="col-sm-4">
									<section class="input">
									<i class="icon-append fa fa-clock-o"></i>
									<input type="text" id="hobbyList-startDate" placeholder="Start Date" data-role="datetimepicker">
									<b class="tooltip tooltip-top-right"></b></section>
									<section class="view"></section>
								</div>
								<div class="col-sm-2"><section><label for="hobbyList-endDate" class="label">End Date:</label></section></div>
								<div class="col-sm-4">
									<section class="input">
									<i class="icon-append fa fa-clock-o"></i>
									<input type="text" id="hobbyList-endDate" placeholder="End Date" data-role="datetimepicker">
									<b class="tooltip tooltip-top-right"></b></section>
									<section class="view"></section>
								</div>
							</div>
							<div class="row">
								<div class="col-sm-2"><section><label for="hobbyList-desc" class="label">Desc:</label></section></div>
								<div class="col-sm-4">
									<section class="input">
									<input type="text" id="hobbyList-desc" placeholder="Desc">
									<b class="tooltip tooltip-top-right"></b></section>
									<section class="view"></section>
								</div>
								<div class="col-sm-2"><section><label for="hobbyList-document" class="label">Document:</label></section></div>
								<div class="col-sm-4">
									<section class="input">
									<input type="hidden" id="hobbyList-document" placeholder="Document" data-role="xuploadfield" data-inline="false" data-file-type="PERSONPHOTO">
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
							<button type="button" class="btn btn-primary" id="hobbyList-btnSave"><span class="fa fa-save"></span></button>
							<button type="button" class="btn btn-close" id="hobbyList-btnClose"><span class="fa fa-close"></span></button>
						</div>
					</footer>
				</div>
				</div></div></div></div></div>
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
	<script src="../js/bootstrap-multiselect.js"></script>
	<script src="../js/select2.js"></script>
	<script src="../js/jquery.bootstrap-duallistbox.js"></script>
	<script src="../js/jquery.autocomplete.js"></script>
	<script type="text/javascript">
		var crudPerson,mainFormPerson,searchFormPerson;
		$(document).ready(function() {
			var lFormConfig = <%=BeanMetaFactory.getInstance().getBeanMeta(PersonBean.class).getJsonConfig()%>;
			var lConfig = {
					resource: "person",
					autoRefresh: true,
					multipart:true,
					postNewHandler:function() {
						onChangeMarried();
						onChangeFavSport();
						return true;
					},
					postModifyHandler:function(pData) {
						
						
						onChangeMarried(pData.spouseName);
						onChangeFavSport(pData.favSportCountry);
						return true;
					} ,
					postSearchHandler:function(pData) {

						console.log(pData);return true;
					} 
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
			var lCrudPerson$ = $('#contPerson').xcrudwrapper(lConfig);
			crudPerson = lCrudPerson$.data('xcrudwrapper');
			mainFormPerson = crudPerson.options.mainForm;
			searchFormPerson = crudPerson.options.searchForm;
			crudPerson.options.mainForm$.find('#married').on('change', function() {
				onChangeMarried();
			});
			crudPerson.options.mainForm$.find('#favSport').on('change', function() {
				onChangeFavSport();
			});
			$('#btnDownloadProfile').on('click',function() {
				downloadServerFile('person/viewpdf/4',$(this),'GET');

			});
/* ---- Ajay ---- */

			var mainForm1 = crudPerson.options.mainForm;
			//console.log(mainForm1.fieldMap);
			mainForm1.fields[6].label = "Lets see";
			var genderObj = {"text":"Trans", "value":"T"};
			mainForm1.options.fields[6].dataSetValues.push(genderObj);
			mainForm1.init();
			
			
			
			
/* ---- Ajay ---- */
		});
		function onChangeMarried(pSpouseName) {
			var lMarried = mainFormPerson.getField('married').getValue();
			var lMarriedFlag = lMarried=='<%=CommonAppConstants.YesNo.Yes.getCode()%>';
			mainFormPerson.enableDisableField('spouseName',lMarriedFlag,!lMarriedFlag);
			mainFormPerson.alterField('spouseName',lMarriedFlag);
			if (pSpouseName!=null)
				mainFormPerson.getField('spouseName').setValue(pSpouseName);
		}
		function onChangeFavSport(pFavSportCountry) {
			var lFavSport = mainFormPerson.getField('favSport').getValue();
			var lFldFavSportCountry = mainFormPerson.getField('favSportCountry');
			lFldFavSportCountry.options.dataSetValues = lFavSport==null?null:'person/sportcountry/'+lFavSport;
			lFldFavSportCountry.init();
			if (pFavSportCountry!=null)
				lFldFavSportCountry.setValue(pFavSportCountry);
		}
		
	</script>


</body>
</html>