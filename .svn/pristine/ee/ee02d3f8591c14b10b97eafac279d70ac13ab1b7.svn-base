<!DOCTYPE html>
<%@page import="com.xlx.commonn.report.ReportConvertorFactory"%>
<%@page import="com.xlx.commonn.bean.BeanFieldMeta"%>
<%@page import="java.util.List"%>
<%@page import="com.xlx.commonn.report.ReportFactory"%>
<%@page import="com.xlx.commonn.report.DefaultHandler"%>
<%@page import="com.xlx.commonn.bean.BeanMeta"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<%
String lId = request.getParameter("id");
DefaultHandler lHandler = ReportFactory.getInstance().getHandler(lId);
int lLimitRecords = lHandler.getLimitRecords();
if (lLimitRecords <= 0) lLimitRecords = Integer.MAX_VALUE;
%>
<html>
	<head>
        <title><%=lHandler.getLabel() %></title>
        <%@include file="includes.jsp" %>
        <link href="../css/bootstrap-datetimepicker.css" rel="stylesheet">
        <link href="../css/datatables.css" rel="stylesheet"/>
		<link rel="stylesheet" type="text/css" href="../css/pivot/pivot.css">
		<link rel="stylesheet" type="text/css" href="../css/pivot/subtotal.css">
		<link rel="stylesheet" type="text/css" href="../css/reactpivot.css">
	</head>
	<body class="skin-blue">
	<jsp:include page="header.jsp">
		<jsp:param name="title" value="<%=lHandler.getLabel() %>" />
		<jsp:param name="desc" value="" />
	</jsp:include>

	<ul class="nav nav-pills">
		 <li class="active"><a href="#tab0" data-toggle="tab">Data</a></li>
		 <li><a href="#tab1" data-toggle="tab">Pivot</a></li>
		 <li><a href="#tab2" data-toggle="tab">Drilldown</a></li>
	</ul>
	<div class="tab-content">
		<div id="tab0" class="tab-pane fade in active">
			<div id="contReportTool">
				<div class="pull-right">
					<button class="btn btn-success" onClick="javascript:showFilter()"><span class="fa fa-search"></span> Search</button>
					<button class="btn btn-default" onClick="javascript:downloadFile('<%=ReportConvertorFactory.DownloadFormat.csv%>')"><span class="fa fa-download"></span> Download CSV</button>
					<button class="btn btn-default" onClick="javascript:downloadFile('<%=ReportConvertorFactory.DownloadFormat.excel%>')"><span class="fa fa-file-excel-o"></span> Download Excel</button>
				</div>
		
				<!-- frmSearch -->
				<div class="xform" id="frmSearch">
					<div class="modal fade" tabindex=-1 id="mdlFilter"><div class="modal-dialog"><div class="modal-content">
					<div class="modal-header">
					<span>Filter</span>
					<button type="button" class="btn btn-sm pull-right" data-dismiss="modal"><i class="fa fa-close"></i></button>
					</div>
					<div class="modal-body">
					<fieldset>
						<div>
			<%
			List<BeanFieldMeta> lFilterFields = lHandler.getFilterFieldMetas();
			for (BeanFieldMeta lBeanFieldMeta : lFilterFields) {
			    if (lBeanFieldMeta.getDataSetType() != null) {
			%>				<div class="row form-group">
								<div class="col-sm-4"><section><label for="<%=lBeanFieldMeta.getName() %>" class="label"><%=lBeanFieldMeta.getLabel() %>:</label></section></div>
								<div class="col-sm-8">
									<section class="select">
									<select id="<%=lBeanFieldMeta.getName()%>"><option value="">Select <%=lBeanFieldMeta.getLabel()%></option></select>
									<b class="tooltip tooltip-top-right"></b><i></i></section>
									<section class="view"></section>
								</div>
							</div>
			<%        
			    } else {
			        BeanFieldMeta.DataType lDataType = lBeanFieldMeta.getDataType();
			        if ((lDataType == BeanFieldMeta.DataType.DATE) || (lDataType == BeanFieldMeta.DataType.TIME) || (lDataType == BeanFieldMeta.DataType.DATETIME)) {
			%>				<div class="row form-group">
								<div class="col-sm-4"><section><label for="<%=lBeanFieldMeta.getName()%>" class="label"><%=lBeanFieldMeta.getLabel()%>:</label></section></div>
								<div class="col-sm-8">
									<section class="input">
									<i class="icon-append fa fa-clock-o"></i>
									<input type="text" id="<%=lBeanFieldMeta.getName()%>" placeholder="<%=lBeanFieldMeta.getLabel()%>" data-role="datetimepicker">
									<b class="tooltip tooltip-top-right"></b></section>
									<section class="view"></section>
								</div>
							</div>
			<%        
			        } else {
			%>				<div class="row form-group">
								<div class="col-sm-4"><section><label for="<%=lBeanFieldMeta.getName()%>" class="label"><%=lBeanFieldMeta.getLabel()%>:</label></section></div>
								<div class="col-sm-8">
									<section class="input">
									<input type="text" id="<%=lBeanFieldMeta.getName()%>" placeholder="<%=lBeanFieldMeta.getLabel()%>">
									<b class="tooltip tooltip-top-right"></b></section>
									<section class="view"></section>
								</div>
							</div>
			<%        
			        }
			    }
			}
			%>
			    		<div class="box-footer">
							<div class="row">
								<div class="col-sm-12">
									<div class="btn-groupX pull-right">
										<button type="button" class="btn btn-enter btn-info btn-lg" id=btnSearch><span class="fa fa-search"></span> Search</button>
				 						<button type="button" class="btn btn-info-inverse btn-lg" id=btnFilterClr>Clear Filter</button>
									</div>
								</div>
							</div>
			    		</div>
					</fieldset>
					</div>
					</div></div></div>
					<fieldset>
						<div class="row">
							<div class="col-sm-12">
								<table class="table table-bordered " id="tblData">
									<thead><tr>
			<%
			List<BeanFieldMeta> lListFields = lHandler.getListFieldMetas();
			for (BeanFieldMeta lBeanFieldMeta : lListFields) {
			%>								<th data-width="80px" data-name="<%=lBeanFieldMeta.getName()%>"><%=lBeanFieldMeta.getLabel() %></th>
			<%    
			}
			%>
									</tr></thead>
								</table>
							</div>
						</div>
					</fieldset>
				</div>
				<!-- frmSearch -->
				<!-- frmMain -->
				<div id="frmMain">
				</div>
		    	<!-- frmMain -->
				
			</div>
		</div>
		<div id="tab1" class="tab-pane fade in">
			<div id="contPivot">
		        <div id="output" class="xform" style="margin:20px;height:440px;overflow-x:auto;overflow-y:auto"></div>
			</div>
		</div>
		<div id="tab2" class="tab-pane fade in">
	    <div id=divReactTable class="xform"></div>
		</div>
	</div>

	<%@ include file="footer.jsp" %>
   	<script src="../js/bootstrap-datetimepicker.js"></script>
   	<script src="../js/datatables.js"></script>

	<script src="../js/pivot/jquery-ui.min.js"></script>
	<script src="../js/pivot/d3.min.js"></script>
	<script src="../js/pivot/jquery.ui.touch-punch.min.js"></script>
	<script src="../js/pivot/plotly-basic-latest.min.js"></script>
	<script src="../js/pivot/clipboard.min.js"></script>
	
	<script src="../js/pivot/pivot.js"></script>
	
	<script src="../js/pivot/d3_renderers.js"></script>
	<script src="../js/pivot/plotly_renderers.js"></script>
	<script src="../js/pivot/export_renderers.js"></script>
	<script src="../js/pivot/subtotal.js"></script>

	<script src='../js/react-pivot-standalone-4.1.0.js'></script>
	<!-- <script src='../js/react-pivot-standalone-1.12.0.min.js'></script> -->

	<script type="text/javascript">
	var crudReportTool$,crudReportTool;
	$(document).ready(function() {
		var lFormConfig = <%=lHandler.getBeanMeta().getJsonConfig()%>;
		var lConfig = {
				tableConfig : {order:[]},
				resource: "rpttl/<%=lId%>",
				postSearchHandler:function(pData, pDataArray) {
					$('#mdlFilter').modal('hide');
					if (pData && pData.length > <%=lLimitRecords%>) {
						alert("Showing only <%=lLimitRecords%> records. Please refine filter or use download.");
					}
					if (pDataArray) {
						var lTitles = [];
						var lColumns = crudReportTool.options.tableConfig.columnNames;
						var lFieldMap = {};
						$.each(crudReportTool.options.fields,function(pIdx,pVal){
							lFieldMap[pVal.name] = pVal;
						});
						$.each(lColumns, function(pIdx,pVal){
							var lField = lFieldMap[pVal];
							lTitles.push(lField?lField.label:pVal);
						});
						pDataArray.unshift(lTitles);
						buildPivotTable(pDataArray);
						pDataArray.shift();
						buildReactTable(pData,lColumns,lFieldMap);
					} else
						buildPivotTable(pData);
					return true;
				}
			};
		lConfig = $.extend(lConfig, lFormConfig);
		crudReportTool$ = $('#contReportTool').xcrudwrapper(lConfig);
		crudReportTool=crudReportTool$.data('xcrudwrapper');
		
		// pivot table
		var lClipboard = new ClipboardJS('#copy-table-button', {
			target: function(trigger) {
				return $('#output .pvtTable')[0];
			}
		});
		lClipboard.on('success',function(e) {
				if (document.selection && document.selection.empty) document.selection.empty();
				else if (window.getSelection) window.getSelection().removeAllRanges();
			}
		);
	});
	function showFilter() {
		showModal($('#mdlFilter'));
	}
	function downloadFile(pFormat){
		var lFilter=crudReportTool.options.searchForm.getValue();
		lFilter.columnNames = crudReportTool.options.tableConfig.columnNames;
		downloadServerFile("rpttl/<%=lId%>/download/"+pFormat,$(this),'POST',JSON.stringify(lFilter));
	}
	function buildPivotTable(pData) {
		var lDataClass = $.pivotUtilities.SubtotalPivotData;
		var lRenderers = $.extend(
		$.pivotUtilities.renderers,
			$.pivotUtilities.plotly_renderers,
			$.pivotUtilities.d3_renderers,
			$.pivotUtilities.export_renderers,
			$.pivotUtilities.subtotal_renderers
		);
		var lStrState = localStorage.getItem('pivot-state-<%=lId%>'); 
		var lState = lStrState==null?{}:JSON.parse(lStrState);
		lState.dataClass = lDataClass;
		lState.renderers = lRenderers;
		lState.onRefresh = function(pConfig) {
			var lConfigCopy = JSON.parse(JSON.stringify(pConfig));
			delete lConfigCopy["aggregators"];
			delete lConfigCopy["renderers"];
			delete lConfigCopy["rendererOptions"];
			delete lConfigCopy["localeStrings"];
			localStorage.setItem('pivot-state-<%=lId%>', JSON.stringify(lConfigCopy, undefined, 2));
		};
		$("#contPivot #output").pivotUI(pData, lState , true);
	}
	var formatterCache = {};
	function getNumberFormatter(pFormat) {
		var lNumberFormatter = formatterCache[pFormat];
		if (!lNumberFormatter) {
			lNumberFormatter = new NumberFormatter(pFormat);
			formatterCache[pFormat] = lNumberFormatter;
		}
		return lNumberFormatter;
	}
	function getDateFormatter(pFormat) {
		var lDateFormatter = formatterCache[pFormat];
		if (!lDateFormatter) {
			lDateFormatter = new SimpleDateFormat(pFormat);
			formatterCache[pFormat] = lDateFormatter;
		}
		return lDateFormatter;
	}
	function buildReactTable(pData, pColumns, pFieldMap) {
		var lSummaries = [
			{field:"age", compute:"sum"}
			,{field:"age", compute:"count"}
			,{field:"age", compute:"min"}
			,{field:"age", compute:"max"}
			,{field:"age", compute:"avg"}
			,{field:"salary", compute:"sum"}
			,{field:"salary", compute:"count"}
			,{field:"salary", compute:"min"}
			,{field:"salary", compute:"max"}
			,{field:"salary", compute:"avg"}
		];
		var lReactTable = document.getElementById('divReactTable')
		var lDimensions = [];
		var lCalculations = [];
		$.each(pColumns, function(pIdx,pVal){
			var lField = pFieldMap[pVal];
			lDimensions.push({
				value: pVal, 
				title: lField?lField.label:pVal, 
				className:"col"+lField.dataType,
				template: getReactPivotTemplate(lField)
			});
		});
		$.each(lSummaries, function(pIdx,pSummary){
			var lField = pFieldMap[pSummary.field];
			if (lField) {
				var lCalculation = {};
				lCalculation.title = (lField?lField.label:pSummary)+'('+pSummary.compute+')';
				lCalculation.value = pSummary.field+pSummary.compute;
				lCalculation.className = "col"+lField.dataType;
				lCalculation.template = getReactPivotTemplate(lField, pSummary);
				lCalculations.push({
					title: (lField?lField.label:pSummary)+'('+pSummary.compute+')',
					value: pSummary.field+pSummary.compute,
					className: "col"+lField.dataType,
					template: getReactPivotTemplate(lField, pSummary)
				});
			}
		});
		
		ReactPivot(lReactTable, {
		    rows: pData,
		    dimensions: lDimensions,
		    activeDimensions : ["Date of Birth","Gender"],
		    calculations: lCalculations,
		    csvDownloadFileName: "table.csv",
		    defaultStyles: !0,
		    nPaginateRows: 35,
		    tableClassName:"table table-bordered dataTable",
            soloText: "solo",
            subDimensionText: "Sub Dimension...",
		    reduce: function(pRow, pMemo) {
		    	$.each(lSummaries, function(pIdx,pVal){
		    		var lField = pFieldMap[pVal.field];
		    		if (lField) {
			    		var lKey = pVal.field + pVal.compute;
			    		var lValue = pRow[pVal.field];
			    		if (lField.dataType==INTEGER)
			    			lValue = parseInt(lValue);
			    		else if (lField.dataType==DECIMAL)
			    			lValue = parseFloat(lValue);
			    		else
			    			lValue = null;
			    		if (lValue != null) {
			    			if (pVal.compute == 'sum')
			    				pMemo[lKey] = (pMemo[lKey]||0) + lValue;
			    			else if (pVal.compute == 'count')
			    				pMemo[lKey] = (pMemo[lKey]||0) + 1;
			    			else if (pVal.compute == 'min') {
			    				if (pMemo[lKey])
			    					pMemo[lKey] = pMemo[lKey]<lValue?pMemo[lKey]:lValue;
			    				else
			    					pMemo[lKey] = lValue;
			    			}
			    			else if (pVal.compute == 'max') {
			    				if (pMemo[lKey])
			    					pMemo[lKey] = pMemo[lKey]>lValue?pMemo[lKey]:lValue;
			    				else
			    					pMemo[lKey] = lValue;
			    			} else if (pVal.compute == 'avg') {
			    				pMemo[lKey+'.sum'] = (pMemo[lKey+'.sum']||0) + lValue;
			    				pMemo[lKey+'.count'] = (pMemo[lKey+'.count']||0) + 1;
			    				pMemo[lKey] = pMemo[lKey+'.sum']/pMemo[lKey+'.count'];
			    			}
			    		}
		    		}
		    	});
		    	return pMemo;
		    }
		});
	}
	function getReactPivotTemplate(pField, pSummary) {
		if ((pField.dataType==DECIMAL)||(pField.dataType==INTEGER)) {
			return function(pCellVal,pRow) {
				var lFormat = pSummary?pSummary.format:null;
				if (!lFormat) {
					lFormat = (pSummary && (pSummary.compute=="count"))||(pField.dataType==INTEGER)
						?FORMAT_INTEGER:FORMAT_DECIMAL;
				}
				var lFormatter = getNumberFormatter(lFormat);
				return lFormatter.formatNumber(pCellVal);
			};
		} else if ((pField.dataType==DATE)||(pField.dataType==TIME)||(pField.dataType==DATETIME)) {
			return function(pCellVal,pRow) {
				var lFormat = pSummary?pSummary.format:null;
				if (!lFormat) {
					lFormat = pField.dataType==DATE?FORMAT_DATE:(pField.dataType==TIME?FORMAT_TIME:FORMAT_DATETIME);
				}
				var lFormatter = getDateFormatter(lFormat);
				//return pCellVal+"****";
				return lFormatter.formatDate(pCellVal);
			};
		}
	}
	</script>


</body>
</html>