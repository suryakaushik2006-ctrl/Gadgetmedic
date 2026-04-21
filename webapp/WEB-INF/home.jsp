<!DOCTYPE html>
<%
String lSec = request.getParameter("sec");
%>

<html>
    <head>
        <title>Home</title>
        <%@include file="includes.jsp" %>
        <link href="../css/datatables.css" rel="stylesheet"/>
        <link href="../css/bootstrap-datetimepicker.css" rel="stylesheet">
        <link href="../css/dataTables.bootstrap.css" rel="stylesheet">
    </head>
    <body class="skin-blue">
    <jsp:include page="header.jsp">
    	<jsp:param name="title" value="" />
    	<jsp:param name="desc" value="" />
    </jsp:include>

    	<%@include file="footer.jsp" %>
	   	<script src="../js/bootstrap-datetimepicker.js"></script>
	   	<script src="../js/datatables.js"></script>
		<script src="../js/dataTables.bootstrap.js"></script>
	<script type="text/javascript">
<%
if (lSec != null) {
%>
		$(document).ready(function() {
			showRemotePage('security','modal-sm', false, 'Security Settings');
		});
<%}%>
		function handleClock(pMillis) {
		}
	</script>
    </body>
</html>