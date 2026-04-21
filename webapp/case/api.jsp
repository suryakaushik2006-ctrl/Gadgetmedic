<%@page import="java.util.ArrayList"%>
<%@page import="org.glassfish.jersey.server.model.ResourceMethod"%>
<%@page import="org.glassfish.jersey.server.model.Resource"%>
<%!
void appendMethods(String uriPrefix, Resource resource,ArrayList<ResourceMethod> pList) {
    for (ResourceMethod resourceMethod: resource.getResourceMethods()) {
        pList.add(resourceMethod);
    }
    for (Resource childResource: resource.getChildResources()) {
        appendMethods(uriPrefix + childResource.getPath(), childResource, pList);
    }
}
%>
<%
Resource lResource = Resource.from(Class.forName("com.xlx.treds.master.rest.HolidayMasterResource"));
ArrayList<ResourceMethod> lList = new ArrayList<ResourceMethod>();
appendMethods("", lResource, lList);
%>
<html>
<head>
<%
%>
</head>
<body>
</body>
</html>