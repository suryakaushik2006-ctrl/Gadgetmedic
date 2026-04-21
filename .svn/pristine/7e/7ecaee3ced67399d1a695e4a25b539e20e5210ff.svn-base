<%@page import="com.xlx.commonn.bo.IServerFileHandler"%>
<%@page import="com.xlx.commonn.CommonBusinessException"%>
<%@page import="com.xlx.commonn.bo.FileUploaderFactory.UploadSettingBean"%>
<%@page import="com.xlx.commonn.bo.FileUploaderFactory"%>
<%@page import="com.xlx.commonn.utilities.SecurityUtils"%>
<%@page import="com.xlx.commonn.bean.FileUploadBean"%>
<%@page import="org.apache.commons.lang.StringEscapeUtils"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.Enumeration"%>
<%
String lUrl = (String)request.getAttribute("url");
if (lUrl == null)
    lUrl = request.getParameter("url");
lUrl = SecurityUtils.escapeJavascript(lUrl);
UploadSettingBean lUploadSettingBean = FileUploaderFactory.getInstance().getUploadSettingBean(lUrl);
if (lUploadSettingBean == null)
	throw new CommonBusinessException("Invalid file upload");
%>
	<div class="content" id="contFileUpload">
		<!-- frmMain -->
    	<div class="xform" id="frmUploadMain">
   			<div class="row box-body">
				<div class="col-sm-4"><section><label class="label">File:</label></section></div>
				<div class="col-sm-8"><section><label class="label" id="sect-filename"></label></section></div>
			</div>
			<div class="row">
				<div class="col-sm-12">
	    			<div style="width:0px;height:0px;overflow:hidden"><input type=file id="txtFile"/></div>
					<div class="btn-groupX pull-right">
						<button type="button" class="btn btn-default" data-dismiss="modal"><span class="fa fa-close"></span> Close</button>
					</div>
					<div class="btn-groupX pull-right hidden" id="btn-grp-sel">
		    			<button type="button" id="upl-btn-select" class="btn btn-success"><span class="fa fa-upload"></span> Select File</button>
<%
if (lUploadSettingBean.isLoadFromServer()) {
%>
		    			<button type="button" id="upl-btn-check" class="btn btn-success"><span class="fa fa-"></span> Check on Server</button>
<%	
}
%>
					</div>
					<div class="btn-groupX pull-right hidden" id="btn-grp-upl">
		    			<button type="button" id="upl-btn-upload" class="btn btn-success"><span class="fa fa-upload"></span> Upload</button>
						<button type="button" id="upl-btn-clear" class="btn btn-default"><span class="fa fa-remove"></span> Clear</button>
					</div>
					<div class="btn-groupX pull-right hidden" id="btn-grp-ref">
						<button type="button" id="upl-btn-refresh" class="btn btn-success"><span class="fa fa-refresh"></span> Refresh</button>
					</div>
				</div>
			</div>
    	</div>
    	<!-- frmMain -->
	</div>
	<style>
	#contFileUpload section {
		margin:0px !important;
	}
	#contFileUpload.content {
		padding:0px 10px !important;
	}
	</style>
   	<script id="tplUploadStatus" type="text/x-handlebars-template">
		<div class="row">
			<div class="col-sm-4"><section><label class="label">File:</label></section></div>
			<div class="col-sm-8"><section><label class="label">{{fileName}}</label></section></div>
		</div>
		<div class="row">
			<div class="col-sm-4"><section><label class="label">File Id:</label></section></div>
			<div class="col-sm-8"><section><label class="label">{{id}}</label></section></div>
		</div>
		{{#ifCond progress ">=" 0}}<div class="row"><div class="col-sm-12">
			<div class="progress">
  				<div class="progress-bar progress-bar-success active" role="progressbar" style="width: {{progress}}%">
    				<span id="current-progress">{{progress}}%</span>
 				</div>
			</div>
		</div></div>{{/ifCond}}
		<div class="row">
			<div class="col-sm-4"><section><label class="label">Record Count:</label></section></div>
			<div class="col-sm-8"><section><label class="label">{{recordCount}}</label></section></div>
		</div>
		<div class="row">
			<div class="col-sm-4"><section><label class="label">Status:</label></section></div>
			<div class="col-sm-8"><section><label class="label">{{status}}</label></section></div>
		</div>
		{{#if successCount}}<div class="row">
			<div class="col-sm-4"><section><label class="label">Success:</label></section></div>
			<div class="col-sm-8"><section><label class="label">{{successCount}}</label></section></div>
		</div>{{/if}}
		{{#if errorCount}}<div class="row">
			<div class="col-sm-4"><section><label class="label">Error:</label></section></div>
			<div class="col-sm-8"><section><label class="label">{{errorCount}}</label></section></div>
		</div>{{/if}}
		{{#if returnFileName}}<div class="row">
			<div class="col-sm-4"><section><label class="label">Return File:</label></section></div>
			<div class="col-sm-8"><section><label class="label">{{returnFileName}}
			<button type="button" class="btn btn-sm btn-default" onClick="javascript:downRtnFile()" id="upl-btn-dnrt"><span class="fa fa-download"></span></button></label></section></div>
		</div>{{/if}}
		{{#if remarks}}
			<div class="row"><div class="col-sm-12"><section><label class="label"><span class="text-danger">{{remarks}}</span></label></section></div></div>
		{{/if}}
		<div class="row">
			<div class="col-sm-12"><section><label class="label"><b>NOTE:</b> Click Refresh button to download response file and check errors if any.</label></section></div>
		</div>
	</script>
   	<script id="tplFileList" type="text/x-handlebars-template">
		<h4>Files on Server</h4>
		<table class="table table-bordered table-condensed">
			<thead><tr><th>Name</th><th>Date Modified</th><th>Size</th><th></th></thead>
			<tbody>
{{#each this}}
				<tr>
					<td>{{<%=IServerFileHandler.FIELD_FILENAME%>}}</td>
					<td>{{<%=IServerFileHandler.FIELD_TIMESTAMP%>}}</td>
					<td>{{<%=IServerFileHandler.FIELD_SIZE%>}}</td>
					<td><button class="btn btn-sm btn-success" onClick="javascript:uploadDataFile('{{<%=IServerFileHandler.FIELD_FILENAME%>}}')">Load</button></td>
				</tr>
{{/each}}
			</tbody>
		</table>
	</script>
	<script type="text/javascript">
	var file$, curLoc,tplUploadStatus,tplFileList, fileId;
	$(document).ready(function() {
		file$ = $('#frmUploadMain #txtFile');
		tplUploadStatus = Handlebars.compile($('#tplUploadStatus').html());
		tplFileList = Handlebars.compile($('#tplFileList').html());
		$('#frmUploadMain #upl-btn-select').on('click', function(pEvent){
			file$.trigger('click');
		});
		$('#frmUploadMain #upl-btn-check').on('click', function(pEvent){
			checkFilesOnServer();
		});
		$('#frmUploadMain #upl-btn-clear').on('click', function(pEvent){
			file$.val(null);
			setUploadFormState();
		});
		$('#frmUploadMain #txtFile').on('change', function(pEvent){
			setUploadFormState();
		});
		$('#frmUploadMain #upl-btn-refresh').on('click', function(pEvent){
			refreshUploadState(true);
		});
		
		$('#frmUploadMain #upl-btn-upload').on('click', function(pEvent){
			uploadDataFile();
		});
		setUploadFormState();
	});
	function setUploadFormState() {
		var lFileName = "";
		if (file$[0].files.length > 0) {
			lFileName = file$[0].files[0].name;
			$('#frmUploadMain #btn-grp-sel').addClass('hidden');
			$('#frmUploadMain #btn-grp-upl').removeClass('hidden');
		} else {
			$('#frmUploadMain #btn-grp-sel').removeClass('hidden');
			$('#frmUploadMain #btn-grp-upl').addClass('hidden');
		}
		$('#frmUploadMain #sect-filename').html(htmlEscape(lFileName));
	}
	function refreshUploadState(pManual) {
		var lBtn$ = $(this);
		lBtn$.prop('disabled',true);
		$.ajax({
			url:'upload/data/'+fileId,
		    type: 'GET',
		    success: function(pObj){
		    	$('#frmUploadMain .box-body').html(tplUploadStatus(pObj));
		    	if (!!!pManual && (pObj.status == '<%=FileUploadBean.Status.Pending.toString()%>'))
		    		setTimeout(refreshUploadState,1000);
		    },
		    error: errorHandler,
		    complete: function() {
		    	lBtn$.prop('disabled',false);
		    }
		});
	}
	function checkFilesOnServer() {
		$.ajax({
			url:'upload/check/<%=lUrl%>',
		    type: 'GET',
		    success: function(pObj){
		    	$('#frmUploadMain .box-body').html(tplFileList(pObj));
		    	$('#frmUploadMain #btn-grp-sel').addClass('hidden');
		    },
		    error: errorHandler
		});
	}
	
	function uploadDataFile(pFileName) {
		if ((file$[0].files.length == 0) && (pFileName == null))
			return;
		var lData = new FormData();
		if (pFileName != null)
			lData.append("<%=IServerFileHandler.FIELD_FILENAME%>", pFileName);
		else
			lData.append("filecontent",file$[0].files[0]);
<%
Enumeration<String> lParamNames = request.getParameterNames();
while (lParamNames.hasMoreElements()) {
String lParamName = StringEscapeUtils.escapeHtml(lParamNames.nextElement());
String lParamValue = StringEscapeUtils.escapeHtml(request.getParameter(lParamName));
%>				lData.append("<%=lParamName%>", "<%=lParamValue%>");
<%
}
%>
		var lBtn$ = $(this);
		lBtn$.prop('disabled',true);
		$.ajax({
			url:'upload/data/<%=lUrl%>',
			data: lData,
		    cache: false,
		    contentType: false,
		    processData: false,
		    type: 'POST',
		    success: function(pObj){
		    	fileId=pObj.id;
		    	$('#frmUploadMain .box-body').html(tplUploadStatus(pObj));
				$('#frmUploadMain #btn-grp-ref').removeClass('hidden');
				$('#frmUploadMain #btn-grp-upl').addClass('hidden');
				$('#frmUploadMain #btn-grp-sel').addClass('hidden');
				setTimeout(refreshUploadState,3000);
		    },
		    error: errorHandler,
		    complete: function() {
		    	lBtn$.prop('disabled',false);
		    }
		});
	}
	
	function downRtnFile() {
		downloadFile('upload/return/' + fileId, $('#upl-btn-dnrt'))
	}
	</script>
