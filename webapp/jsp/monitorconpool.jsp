<%@page import="java.text.DecimalFormat"%>
<%@page import="com.xlx.common.utilities.DBHelper"%>
<%@page import="com.codahale.metrics.Timer"%>
<%@page import="com.codahale.metrics.Meter"%>
<%@page import="com.codahale.metrics.Gauge"%>
<%@page import="com.codahale.metrics.Histogram"%>
<%@page import="com.codahale.metrics.Counter"%>
<%@page import="com.codahale.metrics.MetricRegistry"%>
<%@page import="com.zaxxer.hikari.HikariDataSource"%>
<%!
static DecimalFormat longFormatter = new DecimalFormat("##,##,##,##,##,##,##,##,##0");
static DecimalFormat doubleFormatter = new DecimalFormat("##,##,##,##,##,##,##,##,##0.00############");
static String format(long pLong) {
	return longFormatter.format(pLong);
}
static String format(double pDouble) {
	return doubleFormatter.format(pDouble);
}
%>
<html>
<head>
<style>
body {
	font-family:Arial;
}
h3,h4 {
	margin:5px !important;
}
table, th, td {
	border: 1px solid black;
	font-size: 14px;
}
table {
	border-collapse: collapse;
}
th {
	background-color:#ccc;
	font-weight:bold;
}
th, td {
	padding:0px 5px;
}
</style>
</head>
<body>

<%
HikariDataSource lHikariDataSource = (HikariDataSource)DBHelper.getInstance().getDataSource();
MetricRegistry lMetriRegistry =  (MetricRegistry)lHikariDataSource.getMetricRegistry();
%>
<h3><%=lHikariDataSource.getPoolName() %> <small> <input type="button" value="Refresh" onClick="javascript:location.reload()"></small></h3>
<%
// counters
if (!lMetriRegistry.getCounters().isEmpty()) {
%>
<h4>Counters</h4>
<table><thead><tr><th>Name</th><th>c</th></tr><tbody>
<%
	for (String lName : lMetriRegistry.getCounters().keySet()) {
		Counter lCounter = lMetriRegistry.getCounters().get(lName);
%>
<tr><td><%=lName%></td><td><%=format(lCounter.getCount())%></td></tr>
<%	
	}
%>
</tbody></table>
<%
}

// gauges
if (!lMetriRegistry.getGauges().isEmpty()) {
%>
<h4>Gauges</h4>
<table><thead><tr><th>Name</th><th>Value</th></tr><tbody>
<%
	for (String lName : lMetriRegistry.getGauges().keySet()) {
		Gauge lGauge = lMetriRegistry.getGauges().get(lName);
%>
<tr><td><%=lName%></td><td><%=lGauge.getValue()%></td></tr>
<%	
	}
%>
</tbody></table>
<%
}

// histogram
if (!lMetriRegistry.getHistograms().isEmpty()) {
%>
<h4>Histogram (millis)</h4>
<table><thead><tr><th>Name</th><th>Count</th><th>Min</th><th>Max</th><th>Mean</th>
<th>99 Percentile</th><th>98 Percentile</th><th>95 Percentile</th><th>75 Percentile</th></tr><tbody>
<%
	for (String lName : lMetriRegistry.getHistograms().keySet()) {
		Histogram lHistogram = lMetriRegistry.getHistograms().get(lName);
%>
<tr><td><%=lName%></td><td><%=format(lHistogram.getCount())%></td><td><%=format(lHistogram.getSnapshot().getMin())%></td>
<td><%=format(lHistogram.getSnapshot().getMax())%></td><td><%=format(lHistogram.getSnapshot().getMean())%></td>
<td><%=format(lHistogram.getSnapshot().get99thPercentile())%></td><td><%=format(lHistogram.getSnapshot().get98thPercentile())%></td>
<td><%=format(lHistogram.getSnapshot().get95thPercentile())%></td><td><%=format(lHistogram.getSnapshot().get75thPercentile())%></td>
</tr>
<%	
	}
%>
</tbody></table>
<%
}

// meters
if (!lMetriRegistry.getMeters().isEmpty()) {
%>
<h4>Meters</h4>
<table><thead><tr><th>Name</th><th>Count</th><th>Mean Rate</th><th>One Minute Rate</th><th>Five Minute Rate</th><th>Fifteen Minute Rate</th></tr><tbody>
<%
	for (String lName : lMetriRegistry.getMeters().keySet()) {
		Meter lMeter = lMetriRegistry.getMeters().get(lName);
%>
<tr><td><%=lName%></td><td><%=format(lMeter.getCount())%></td><td><%=format(lMeter.getMeanRate())%></td>
<td><%=format(lMeter.getOneMinuteRate())%></td><td><%=format(lMeter.getFiveMinuteRate())%></td>
<td><%=format(lMeter.getFifteenMinuteRate())%></td></tr>
<%	
	}
%>
</tbody></table>
<%
}

//timers
if (!lMetriRegistry.getTimers().isEmpty()) {
%>
<h4>Timers (nanos)</h4>
<table><thead><tr><th>Name</th><th>Count</th><th>Min</th><th>Max</th><th>Mean</th>
<th>99 Percentile</th><th>98 Percentile</th><th>95 Percentile</th><th>75 Percentile</th></tr><tbody>
<%
	for (String lName : lMetriRegistry.getTimers().keySet()) {
		Timer lTimer = lMetriRegistry.getTimers().get(lName);
%>
<tr><td><%=lName%></td><td><%=format(lTimer.getCount())%></td><td><%=format(lTimer.getSnapshot().getMin())%></td>
<td><%=format(lTimer.getSnapshot().getMax())%></td><td><%=format(lTimer.getSnapshot().getMean())%></td>
<td><%=format(lTimer.getSnapshot().get99thPercentile())%></td><td><%=format(lTimer.getSnapshot().get98thPercentile())%></td>
<td><%=format(lTimer.getSnapshot().get95thPercentile())%></td><td><%=format(lTimer.getSnapshot().get75thPercentile())%></td>
</tr>
<%	
	}
%>
</tbody></table>
<%
}
%>
</body>
</html>