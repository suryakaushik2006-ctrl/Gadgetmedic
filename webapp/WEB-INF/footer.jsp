<%@page import="org.apache.commons.lang.StringUtils"%>
<%@page import="com.xlx.commonn.CommonAppConstants"%>
</aside><!-- /.right-side -->
        </div><!-- ./wrapper -->
		<img class="hidden" src="../images/loading.gif" id="img-loading"/>
		<script>
<%
	String lPageToken = (String)request.getAttribute(CommonAppConstants.HEADER_PAGETOKEN);
	if (StringUtils.isNotBlank(lPageToken)) {
%>		pageData.headers.pageToken = "<%=lPageToken%>";
<%
	}
%>
		</script>
