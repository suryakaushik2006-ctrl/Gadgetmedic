<%@page import="com.xlx.samplen.test.bean.PersonBean"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="org.apache.commons.lang.StringEscapeUtils"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%!
public String formatData(Object pData)
{
	try
	{
		if(pData != null)
			return StringEscapeUtils.escapeXml(pData.toString());
	}
	catch(Exception lEx)
	{
		
	}
	return "";
}
%>
<%
SimpleDateFormat lDateTimeFormatter = BeanMetaFactory.getInstance().getDateTimeFormatter();
String lContextPath=request.getContextPath();
PersonBean lPersonBean = (PersonBean)request.getAttribute("person");
%>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1"></meta>
<title></title>
<style type="text/css">
.tblbig
{
	width:750px;
}
.fldlbl
{
    padding:0px 5px 0px 5px;
    vertical-align:top;
}

.fldval 
{
    font-weight: bold;
    padding:5px 5px 10px 5px;
    vertical-align:top;
}
.sub-table td, .sub-table th {
    padding: 5px;
    border: 1px solid black;
}
.sub-table th {
	background-color:#eee;
}
body
{
	font-size:12px;
    font-family:Arial,Trebuchet MS,Verdana;
}

@page { 
 /*size: 8.50in 9.50in;*//* width height */
 size: A4;   /* auto is the initial value */
 margin-top: 5%;
 margin-left:5%;
 margin-right:5%;
 padding: 0px;
 
 border: 0.5pt solid black;
    @bottom-left {
        content: element(footer);
    }
    @bottom-center {
        font-style: italic; 
        font-size:11px;
        color:black;
        content: counter(page);
	    text-align:center;
    }
    @top-center {
    content: element(current);
    text-align:center;
  }
}
@media print
{
	.pagebreak { height:0; page-break-before:always; margin:0; border-top:none; }
}
@media screen {
    .pagebreak  { height:10px; border-top:0px dotted #999; margin-bottom:13px; }
}
</style>
</head>
<body>
<table border="0" cellspacing="5" cellpadding="0" class="tblbig">
	<tr>
		<td style="text-align:center;">
			<table cellspacing="0" cellpadding="0" border="0" width="100%">
				<tr>
					<td width="10%" align="left"><img src="<%=lContextPath%>/images/logo1.png"></img></td>
					<td style="font-size:16px;text-align:right;padding-right:60px"><b>National Stock Exchange Of India Limited</b></td>
				</tr>
			</table>
		</td>
	</tr>
	<tr>
		<td>				
			<table id="formtbl" name="formtbl" class="" border="0" cellspacing="0" cellpadding="0" width="85%">
				<tr>
					<td class="fldlbl">Name</td>
					<td class="fldlbl">Issuer Name</td>
					<td class="fldlbl">Description</td>
				</tr>
				<tr>
					<td class="fldval"><%=formatData(lPersonBean.getName())%></td>
					<td class="fldval"><%=formatData(lPersonBean.getAge())%></td>
					<td class="fldval"><%=formatData(lPersonBean.getDateOfBirth())%></td>
				</tr>
				
			</table>
		</td>
	</tr>			
</table>	
</body>
</html>