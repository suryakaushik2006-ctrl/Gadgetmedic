<!DOCTYPE html>
<%@page import="com.xlx.commonn.rest.BatchTaskResource"%>
<%@page import="com.xlx.commonn.bean.BeanFieldMeta"%>
<%@page import="com.xlx.commonn.batch.bean.BatchTaskLogBean"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<html>
    <head>
        <title>Batch Tasks</title>
        <%@include file="includes.jsp" %>
        <link href="../css/datatables.css" rel="stylesheet"/>
        <link href="../css/bootstrap-datetimepicker.css" rel="stylesheet">
        <link href="../css/dataTables.bootstrap.css" rel="stylesheet">
    </head>
    <body class="skin-blue">
	    <jsp:include page="header.jsp">
	    	<jsp:param name="title" value="Batch Tasks" />
	    	<jsp:param name="desc" value="" />
	    </jsp:include>
		<div class="container" id="contBatchTasks">		
			<div class="xform" id="frmBatchTasks">
				<fieldset>
					<div class="row">
						<div class="col-sm-2"></div>
						<div class="col-sm-2"><section><label for="taskCode" class="label">Task Code:</label></section></div>
						<div class="col-sm-4">
							<section class="select">
							<select id="taskCode" onChange="javascript:onChangeTaskCode()"><option value="">Select Task Code</option></select>
							<b class="tooltip tooltip-top-right"></b><i></i></section>
						</div>
						<div class="col-sm-2"><button type="button" class="btn btn-success" onClick="javascript:showContainer(true)"><span class="fa fa-file"></span> Show Run History</button></div>
					</div>
				</fieldset>
			</div>
			<div id="divBatchTaskLog"></div>
		</div>		

		<div class="container" style="display:none" id="contBatchTaskLog" >		
			<div class="xform" id="frmSearch">
				<fieldset>
					<div class="row">
						<div class="col-sm-2"><section><label for="taskCode" class="label">Task Code:</label></section></div>
						<div class="col-sm-2">
							<section class="select">
							<select id="taskCode"><option value="">Select Task Code</option></select>
							<b class="tooltip tooltip-top-right"></b><i></i></section>
						</div>
						<div class="col-sm-2"><section><label for="status" class="label">Status:</label></section></div>
						<div class="col-sm-2">
							<section class="select">
							<select id="status"><option value="">Select Status</option></select>
							<b class="tooltip tooltip-top-right"></b><i></i></section>
						</div>
					</div>
					<div class="row">
						<div class="col-sm-2"><section><label for="filtFromDate" class="label">From Date:</label></section></div>
						<div class="col-sm-2">
							<section class="input">
							<i class="icon-append fa fa-clock-o"></i>
							<input type="text" id="filtFromDate" placeholder="From Date" data-role="datetimepicker">
							<b class="tooltip tooltip-top-right"></b></section>
						</div>
						<div class="col-sm-2"><section><label for="filtToDate" class="label">To Date:</label></section></div>
						<div class="col-sm-2">
							<section class="input">
							<i class="icon-append fa fa-clock-o"></i>
							<input type="text" id="filtToDate" placeholder="To Date" data-role="datetimepicker">
							<b class="tooltip tooltip-top-right"></b></section>
						</div>
					</div>
				</fieldset>
				
				<fieldset>
					<div class="row">
						<div class="col-sm-12">
							<div class="btn-group pull-right">
								<button type="button" class="btn btn-primary" id=btnSearch><span class="fa fa-search"></span> Search</button>
								<button type="button" class="btn btn-default data-downloader" data-type="excel"><span class="fa fa-file-excel-o"></span> Download</button>
								<button type="button" class="btn btn-default data-downloader" data-type="csv"><span class="fa fa fa-file-text-o"></span> Download Csv</button>
								<button type="button" class="btn btn-default" onClick="javascript:viewBatchTaskLog()"><span class="fa fa-eye"></span> View Output Log</button>
								<button type="button" class="btn btn-success" onClick="javascript:showContainer(false)"><span class="fa fa-gear"></span> Run Batch Task</button>
							</div>
						</div>
					</div>
				</fieldset>
				<fieldset>
					<div class="row">
						<div class="col-sm-12">
							<table class="table table-bordered table-condensed" id="tblData">
								<thead><tr>
									<th data-width="60px" data-name="id">Id</th>
									<th data-width="60px" data-name="taskCode">Task Code</th>
									<th data-width="120px" data-name="scheduledTime">Scheduled Time</th>
									<th data-width="120px" data-name="startTime">Start Time</th>
									<th data-width="120px" data-name="endTime">End Time</th>
									<th data-width="100px" data-name="status">Status</th>
									<th data-width="150px" data-name="remarks">Remarks</th>
									<th data-width="100px" data-name="invokedBy">Invoked By</th>
								</tr></thead>
							</table>
	
						</div>
					</div>
				</fieldset>
			</div>
			
			<div class="xform" style="display:none" id="frmMain">
			</div>
		</div>


    	<%@include file="footer.jsp" %>
	   	<script src="../js/bootstrap-datetimepicker.js"></script>
	   	<script src="../js/datatables.js"></script>
		<script src="../js/dataTables.bootstrap.js"></script>

		<script id="tplBatchTaskParams" type="text/x-handlebars-template">
		<div class="container" id="contBatchTaskParams">		
			<div class="xform" id="frmMain">
				<fieldset>
{{#each inputParams}}
	{{#if dataSetType}}
					<div class="row">
						<div class="col-sm-2"></div>
						<div class="col-sm-2"><section><label for="{{name}}" class="label">{{label}}:</label></section></div>
						<div class="col-sm-4">
							<section class="select">
							<select id="{{name}}"><option value="">Select {{label}}</option></select>
							<b class="tooltip tooltip-top-right"></b><i></i></section>
							<section class="view"></section>
						</div>
					</div>
	{{else}}
		{{#ifIn dataType '<%=BeanFieldMeta.DataType.DATETIME.toString()%>' '<%=BeanFieldMeta.DataType.DATE.toString()%>' '<%=BeanFieldMeta.DataType.TIME.toString()%>'}}
					<div class="row">
						<div class="col-sm-2"></div>
						<div class="col-sm-2"><section><label for="{{name}}" class="label">{{label}}:</label></section></div>
						<div class="col-sm-4">
							<section class="input">
							<i class="icon-append fa fa-clock-o"></i>
							<input type="text" id="{{name}}" placeholder="{{label}}" data-role="datetimepicker">
							<b class="tooltip tooltip-top-right"></b></section>
							<section class="view"></section>
						</div>
					</div>
		{{else}}
					<div class="row">
						<div class="col-sm-2"></div>
						<div class="col-sm-2"><section><label for="{{name}}" class="label">{{label}}:</label></section></div>
						<div class="col-sm-4">
							<section class="input">
							<input type="text" id="{{name}}" placeholder="{{label}}">
							<b class="tooltip tooltip-top-right"></b></section>
							<section class="view"></section>
						</div>
					</div>
		{{/ifIn}}
	{{/if}}
{{/each}}
				</fieldset>
				<footer>
					<div class="row"><div class="col-sm-8">
						<div class="btn-group pull-right">
							<button type="button" class="btn btn-primary" id=btnSave><span class="fa fa-gear"></span> Run</button>
						</div>
					</div></div>
				</footer>
			</div>
		</div>
		</script>
		<script id="tplBatchLogResponse" type="text/x-handlebars-template">
			<div class="xform">
				<fieldset>
					<div class="row">
						<div class="col-sm-2"><section><label class="label">Id:</label></section></div>
						<div class="col-sm-4"><section><label class="text-info">{{id}}</label></section></div>
						<div class="col-sm-2"><section><label class="label">Task Code:</label></section></div>
						<div class="col-sm-4"><section><label class="text-info">{{taskCode}}</label></section></div>
					</div>
					<div class="row">
						<div class="col-sm-2"><section><label class="label">Start Time:</label></section></div>
						<div class="col-sm-4"><section><label class="text-info">{{startTime}}</label></section></div>
						<div class="col-sm-2"><section><label class="label">End Time:</label></section></div>
						<div class="col-sm-4"><section><label class="text-info">{{endTime}}</label></section></div>
					</div>
					<div class="row">
						<div class="col-sm-2"><section><label class="label">Status:</label></section></div>
						<div class="col-sm-10"><section><label class="text-danger">{{status}} - {{remarks}}</label></section></div>
					</div>
					<div class="row">
						<div class="col-sm-12">
							<section>
								<pre style="height:150px">{{outputLog}}</pre>
							</section>
						</div>
					</div>
					<div class="row">
						<div class="col-sm-12">
						<div class="btn-group pull-right">
							<button class="btn btn-primary" onClick="javascript:refreshBatchTaskState(true)"><i class="fa fa-refresh"></i> Refresh</button>
							<button class="btn btn-default" onClick="javascript:showTaskList(false)"><i class="fa fa-arrow-left"></i> Back</button>
							<button class="btn btn-default" onClick="javascript:showTaskList(true)"><i class="fa fa-arrow-left"></i> Re-run</button>
						</div>
						</div>
					</div>
				</fieldset>
			</div>
		</script>
		
		<script type="text/javascript">
		var frmBatchTasks = null,frmBatchTaskParams = null;
		var batchTaskSettings = null;
		var tplBatchTaskParams,tplBatchLogResponse;
		var crudBatchTaskParams;
		var crudBatchTaskLog;
		var inputParamData,batchTaskLogData;
		$(document).ready(function() {
        	// initialize list form
			var lFormConfig = <%=BeanMetaFactory.getInstance().getBeanMeta(BatchTaskLogBean.class).getJsonConfig()%>;
			var lLogConfig = {
				resource: "batchtask"
				,limitRows: <%=BatchTaskResource.LIMIT_ROWS%>
			};
			lLogConfig = $.extend(lLogConfig, lFormConfig);
			var lCrudBatchTaskLog$ = $('#contBatchTaskLog').xcrudwrapper(lLogConfig);
			crudBatchTaskLog = lCrudBatchTaskLog$.data('xcrudwrapper');
			// 
			var lConfig = {
				fields : [
					{
						"name": "taskCode",
						"label": "Task Code",
						"dataType":"STRING",
						"dataSetType": "STATIC",
						"dataSetValues":[]
					}
				]
			};
			var lFrmBatchLog$ = $('#frmBatchTasks').xform(lConfig);
			frmBatchTasks = lFrmBatchLog$.data('xform');
			tplBatchTaskParams=Handlebars.compile($('#tplBatchTaskParams').html());
			tplBatchLogResponse=Handlebars.compile($('#tplBatchLogResponse').html());
			populateBatchTaskList();
		});
		function populateBatchTaskList() {
			$.ajax({
	            url: 'batchtask/all',
	            type: 'GET',
	            success: function( pObj, pStatus, pXhr) {
	            	batchTaskSettings = {};
	            	var lDataSetVals = [];
	            	$.each(pObj, function(pIdx,pVal){
	            		lDataSetVals.push({value:pVal.taskCode,text:pVal.description + ' (' + pVal.taskCode + ')'});
	            		batchTaskSettings[pVal.taskCode] = pVal;
	            	});
	            	var lTaskCodeFld = frmBatchTasks.getField('taskCode');
	            	lTaskCodeFld.options.dataSetValues = lDataSetVals;
	            	lTaskCodeFld.init();
	            	lTaskCodeFld = crudBatchTaskLog.options.searchForm.getField('taskCode');
	            	lTaskCodeFld.options.dataSetValues = lDataSetVals;
	            	lTaskCodeFld.init();
	            },
	        	error: errorHandler,
	        	complete: function() {
	        	}
	        });
		}
		function onChangeTaskCode() {
			var lTaskCodeFld = frmBatchTasks.getField('taskCode');
			var lTaskCode = lTaskCodeFld.getValue();
			var lSettings = batchTaskSettings[lTaskCode];
			if (!!!lSettings) {
				$('#divBatchTaskLog').html("");
				return;
			}
			$('#divBatchTaskLog').html(tplBatchTaskParams(lSettings));
			var lConfig = {"resource":"batchtask/run/"+lSettings.taskCode, "name":"batchtasklog", "fields":lSettings.inputParams};
			var lFields = [];
			$.each(lSettings.inputParams,function(pIdx,pVal	) {
				lFields.push(pVal.name);
			});
			lConfig.fieldGroups = {"insert":lFields}
			lConfig.postSaveHandler = function(pData) {
				inputParamData = crudBatchTaskParams.options.mainForm.getValue();
				$('#frmBatchTasks').hide();
				$('#divBatchTaskLog').html(tplBatchLogResponse(pData));
				batchTaskLogData = pData;
				setTimeout(refreshBatchTaskState,1000);
				return false;
			}
			var lCrudBatchTaskParams$ = $('#contBatchTaskParams').xcrudwrapper(lConfig);
			crudBatchTaskParams = lCrudBatchTaskParams$.data('xcrudwrapper');
			crudBatchTaskParams.newHandler();
		}
		function refreshBatchTaskState(pManual) {
			var lBtn$ = $(this);
			lBtn$.prop('disabled',true);
			$.ajax({
				url:'batchtask/details/'+batchTaskLogData.taskCode+'/'+batchTaskLogData.id,
			    type: 'GET',
			    success: function(pObj){
			    	$('#divBatchTaskLog').html(tplBatchLogResponse(pObj));
			    	var lLog$ = $("#divBatchTaskLog pre");
			    	lLog$.scrollTop(lLog$[0].scrollHeight);
			    	batchTaskLogData = pObj;
			    	if (!!!pManual 
			    			&& ((pObj.status == '<%=BatchTaskLogBean.Status.Pending.toString()%>') 
			    					|| (pObj.status == '<%=BatchTaskLogBean.Status.Running.toString()%>')))
			    		setTimeout(refreshBatchTaskState,3000);
			    },
			    error: errorHandler,
			    complete: function() {
			    	lBtn$.prop('disabled',false);
			    }
			});
		}
		function showTaskList(pRerun) {
			$('#frmBatchTasks').show();
			frmBatchTasks.setValue(null);
			$('#divBatchTaskLog').html(null);
			if (pRerun) {
				frmBatchTasks.setValue({"taskCode":batchTaskLogData.taskCode});
				onChangeTaskCode();
				crudBatchTaskParams.options.mainForm.setValue(inputParamData);
			}
			inputParamData = null;
			batchTaskLogData = null;
		}
		function viewBatchTaskLog() {
			var lSelectedRow = crudBatchTaskLog.getSelectedRowsData();
			if (lSelectedRow == null) {
				alert("Please select a row.");
				return null;
			}
			$.ajax({
				url:'batchtask/details/'+lSelectedRow.taskCode+'/'+lSelectedRow.id,
			    type: 'GET',
			    success: function(pObj){
					var lMsg = '<pre style="height:200px">'+pObj.outputLog+'</pre>';
			    	alert(lMsg);
			    },
			    error: errorHandler
			});
		}
		function showContainer(pHistory) {
			var lContBatchTasks$ = $('#contBatchTasks');
			var lContBatchTaskLog$ = $('#contBatchTaskLog');
			if (pHistory) {
				lContBatchTasks$.hide(200);
				lContBatchTaskLog$.show(200);
				var lTaskCode = frmBatchTasks.getField('taskCode').getValue();
				if (lTaskCode != null) {
					crudBatchTaskLog.options.searchForm.setValue({"taskCode":lTaskCode});
					crudBatchTaskLog.searchHandler();
				}
			} else {
				lContBatchTaskLog$.hide(200);
				lContBatchTasks$.show(200);
			}
		}
		function handleClock(pMillis) {
		}
		</script>
    </body>
</html>