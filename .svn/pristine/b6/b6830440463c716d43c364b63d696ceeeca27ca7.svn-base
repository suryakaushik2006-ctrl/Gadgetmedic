<%@page import="com.xlx.commonn.IKeyValEnumInterface,java.util.TreeMap,java.util.Map,java.util.HashMap,java.util.ArrayList,com.xlx.commonn.bean.BeanFieldMeta.DataType, com.xlx.commonn.bean.BeanFieldMeta, com.xlx.commonn.bean.BeanMeta,com.xlx.commonn.bean.BeanFieldMeta.DataSetType"%><%@include file="common.jsp"%><%!%><%String lConfig = request.getParameter("config");
BeanMeta lBeanMeta = getBeanMeta(application,lConfig);
String[] lPackageClass = getPackageClassName(lConfig);
String lPackage = lPackageClass[0];
String lClassName = lPackageClass[1];
String lVarName = initLower(lClassName);
StringBuilder lPathBuilder = new StringBuilder();
StringBuilder lParamBuilder = new StringBuilder();
StringBuilder lQueryBuilder = new StringBuilder();
StringBuilder lNotNullCheck = new StringBuilder();
StringBuilder lArrayBuilder = new StringBuilder();

Map<String, String> lImportList = new TreeMap<String, String>();
Map<String, String> lEnumList = new TreeMap<String, String>();

for (BeanFieldMeta lBeanFieldMeta : lBeanMeta.getPrimaryList()) {
    FieldDetailBean lField = getJavaDataTypeDetails(lBeanFieldMeta,lImportList,lEnumList,null);
    lPathBuilder.append("/{").append(lField.fieldName).append("}");
    String lParamVar = "p" + lField.initCapsName;
    lParamBuilder.append(", @PathParam(\"").append(lField.fieldName).append("\") ").append(lField.javaDataType).append(" ").append(lParamVar);
    lQueryBuilder.append(", @QueryParam(\"").append(lField.fieldName).append("\") ").append(lField.javaDataType).append(" ").append(lParamVar);
    if (lNotNullCheck.length() > 0) lNotNullCheck.append(" && ");
    lNotNullCheck.append("(").append(lParamVar).append(" != null)");
    if (lArrayBuilder.length() > 0 ) lArrayBuilder.append(", ");
    lArrayBuilder.append(lParamVar);
}
String lPathString = lPathBuilder.toString();
String lParamString = lParamBuilder.toString();
String lQueryString = lQueryBuilder.toString();%>package <%=lPackage%>.rest;

import groovy.json.JsonBuilder;
import groovy.json.JsonSlurper;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.inject.Singleton;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.ws.rs.Consumes;
import javax.ws.rs.DELETE;
import javax.ws.rs.GET;
import javax.ws.rs.POST;
import javax.ws.rs.PUT;
import javax.ws.rs.Path;
import javax.ws.rs.PathParam;
import javax.ws.rs.Produces;
import javax.ws.rs.QueryParam;
import javax.ws.rs.core.Context;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;
<%for (String lImportClass : lImportList.keySet()) {%>import <%=lImportClass%>;
<%}%>
import <%=lPackage%>.bean.<%=lClassName%>Bean;
import <%=lPackage%>.bo.<%=lClassName%>BO;
import com.xlx.commonn.AuthenticationHandler;
import com.xlx.commonn.BeanMetaFactory;
import com.xlx.commonn.CommonAppConstants;
import com.xlx.commonn.CommonValidationException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.Secured;
import com.xlx.commonn.bean.BeanFieldMeta;
import com.xlx.commonn.bean.BeanFieldMeta.ValidationFailBean;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.report.ReportConvertorFactory;
import com.xlx.commonn.user.bean.IAppUserBean;
import com.xlx.commonn.other.bean.FileDownloadBean;
<%for (String lImportClass : lEnumList.keySet()) {
    if (lImportClass.substring(0, lImportClass.lastIndexOf('.')).equals(lPackage + ".bean")) continue;%>import <%=lImportClass%>;
<%}%>
@Path("/<%=lBeanMeta.getName().toLowerCase()%>")
@Singleton
public class <%=lClassName%>Resource {

	public static final Logger logger = LoggerFactory.getLogger(<%=lClassName%>Resource.class);

    private <%=lClassName%>BO <%=lVarName%>BO;
    private BeanMeta <%=lVarName%>BeanMeta;
	private List<String> defaultListFields, lovFields;
	
    public <%=lClassName%>Resource() {
        super();
        <%=lVarName%>BO = new <%=lClassName%>BO();
        <%=lVarName%>BeanMeta = BeanMetaFactory.getInstance().getBeanMeta(<%=lClassName%>Bean.class);
<%StringBuilder lJsonFieldsForLov = new StringBuilder();
StringBuilder lJsonFieldsForList = new StringBuilder();
List<BeanFieldMeta> lFieldList = lBeanMeta.getDatabaseFields(BeanMeta.FIELDGROUP_LIST);
if (lFieldList == null) lFieldList = lBeanMeta.getDatabaseFieldList();
for (int lPtr=0;lPtr<lFieldList.size();lPtr++) {
    BeanFieldMeta lBeanFieldMeta = lFieldList.get(lPtr);
    if (isListField(lBeanFieldMeta)) {
        if (lJsonFieldsForList.length() > 0) lJsonFieldsForList.append(",");
        if (lPtr < 2) {
            if (lJsonFieldsForLov.length() > 0) lJsonFieldsForLov.append(",");
        	lJsonFieldsForLov.append("\"").append(lBeanFieldMeta.getName()).append("\"");
        }
        lJsonFieldsForList.append("\"").append(lBeanFieldMeta.getName()).append("\"");
    }
}%>        defaultListFields = Arrays.asList(new String[]{<%=lJsonFieldsForList.toString()%>});
        lovFields = Arrays.asList(new String[]{<%=lJsonFieldsForLov.toString()%>});
    }
    
    @GET
    @Produces(MediaType.TEXT_HTML)
    public void page(@Context HttpServletRequest pRequest, @Context HttpServletResponse pResponse
        , @QueryParam("new") Boolean pNew <%=lQueryString%>) throws Exception {
        if (pNew != null)
            pRequest.setAttribute(CommonAppConstants.PARAM_NEW, pNew);
        else if (<%=lNotNullCheck.toString()%>) {
            Object[] lKey = new Object[]{<%=lArrayBuilder.toString()%>};
            String lModify = new JsonBuilder(lKey).toString();
            pRequest.setAttribute(CommonAppConstants.PARAM_MODIFY, lModify);
        }
        pRequest.getRequestDispatcher("/WEB-INF/<%=lBeanMeta.getName().toLowerCase()%>.jsp").forward(pRequest, pResponse);
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "<%=lBeanMeta.getName().toLowerCase()%>-view")
    @Path("<%=lPathString%>")
    public String get(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest
        <%=lParamString%>) throws Exception {
        <%=lClassName%>Bean lFilterBean = new <%=lClassName%>Bean();
<%for (BeanFieldMeta lBeanFieldMeta : lBeanMeta.getPrimaryList()) {%>        lFilterBean.set<%=initCaps(lBeanFieldMeta.getName())%>(p<%=initCaps(lBeanFieldMeta.getName())%>);
<%}%>        <%=lClassName%>Bean l<%=lClassName%>Bean = <%=lVarName%>BO.findBean(pExecutionContext, lFilterBean);
        return <%=lVarName%>BeanMeta.formatAsJson(l<%=lClassName%>Bean);
    }

    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Secured(secKey = "<%=lBeanMeta.getName().toLowerCase()%>-view")
    @Path("/all")
    public String list(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pFilter) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        JsonSlurper lJsonSlurper = new JsonSlurper();
        Map<String, Object> lMap = (Map<String, Object>)lJsonSlurper.parseText(pFilter);
        <%=lClassName%>Bean lFilterBean = new <%=lClassName%>Bean();
        <%=lVarName%>BeanMeta.validateAndParse(lFilterBean, lMap, null, null);

        List<String> lFields = (List<String>)lMap.get(BeanMeta.PARAM_COLUMNNAMES);
        if (lFields == null) lFields = defaultListFields;
        List<<%=lClassName%>Bean> l<%=lClassName%>List = <%=lVarName%>BO.findList(pExecutionContext, lFilterBean, lFields, lUserBean);

        List<Object[]> lResults = new ArrayList<Object[]>();
        for (<%=lClassName%>Bean l<%=lClassName%>Bean : l<%=lClassName%>List) {
            lResults.add(<%=lVarName%>BeanMeta.formatAsArray(l<%=lClassName%>Bean, null, lFields, true));            
        }
        return new JsonBuilder(lResults).toString();
    }

    @POST
    @Secured(secKey = "<%=lBeanMeta.getName().toLowerCase()%>-view")
    @Path("/download/{format}")
    public Response download(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pFilter, @PathParam("format") ReportConvertorFactory.DownloadFormat pFormat) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        JsonSlurper lJsonSlurper = new JsonSlurper();
        Map<String, Object> lMap = (Map<String, Object>)lJsonSlurper.parseText(pFilter);
        <%=lClassName%>Bean lFilterBean = new <%=lClassName%>Bean();
        <%=lVarName%>BeanMeta.validateAndParse(lFilterBean, lMap, null, null);

        List<String> lFields = (List<String>)lMap.get(BeanMeta.PARAM_COLUMNNAMES);
        if (lFields == null) lFields = defaultListFields;
        List<<%=lClassName%>Bean> l<%=lClassName%>List = <%=lVarName%>BO.findList(pExecutionContext, lFilterBean, lFields, lUserBean);

        FileDownloadBean lFileDownloadBean = ReportConvertorFactory.getInstance().convertData(<%=lVarName%>BeanMeta.formatBeansAsList(l<%=lClassName%>List, null, 
        		lFields, true), "<%=lClassName%>", <%=lVarName%>BeanMeta.getFieldLabelList(null, lFields).toArray(new String[0]), pFormat);
        
        return lFileDownloadBean.getResponseForSendFile();
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Secured
    @Path("/all")
    public String lov(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
<%
        StringBuilder lValueJavaString = new StringBuilder();
        StringBuilder lDisplayJavaString = null;
        for (BeanFieldMeta lBeanFieldMeta : lBeanMeta.getDatabaseFieldList()) {
            if (lBeanFieldMeta.isNonDatabase()) continue;
            if (lBeanFieldMeta.getFieldType() == FieldType.PRIMARY) {
                if (lValueJavaString.length() > 0)
					lValueJavaString.append(" + \",\" ");
                lValueJavaString.append("l").append(lClassName).append("Bean.get").append(initCaps(lBeanFieldMeta.getName())).append("()");
            } else if (lDisplayJavaString == null) {
                lDisplayJavaString = new StringBuilder();
                lDisplayJavaString.append("l").append(lClassName).append("Bean.get").append(initCaps(lBeanFieldMeta.getName())).append("()");
            }
        }
        %>        List<<%=lClassName%>Bean> l<%=lClassName%>List = <%=lVarName%>BO.findList(pExecutionContext, null, lovFields, lUserBean);
        List<Map<String, Object>> lResults = new ArrayList<Map<String, Object>>();
        for (<%=lClassName%>Bean l<%=lClassName%>Bean : l<%=lClassName%>List) {
            Map<String, Object> lData = new HashMap<String, Object>();
            lData.put(BeanFieldMeta.JSONKEY_VALUE, <%=lValueJavaString.toString() %>);
            lData.put(BeanFieldMeta.JSONKEY_TEXT, <%=lDisplayJavaString.toString() %>);
            lResults.add(lData);
        }
        return new JsonBuilder(lResults).toString();
    }

    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "<%=lBeanMeta.getName().toLowerCase()%>-manage")
    public void insert(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pMessage) throws Exception {
        save(pExecutionContext, pRequest, pMessage, true);
    }

    @PUT
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "<%=lBeanMeta.getName().toLowerCase()%>-manage")
    public void update(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pMessage) throws Exception {
        save(pExecutionContext, pRequest, pMessage, false);
    }
    
    private void save(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pMessage, boolean pNew) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        <%=lClassName%>Bean l<%=lClassName%>Bean = new <%=lClassName%>Bean();
        List<ValidationFailBean> lValidationFailBeans = <%=lVarName%>BeanMeta.validateAndParse(l<%=lClassName%>Bean, 
            pMessage, pNew ? BeanMeta.FIELDGROUP_INSERT : BeanMeta.FIELDGROUP_UPDATE, null);
        if ((lValidationFailBeans != null) && (lValidationFailBeans.size() > 0))
            throw new CommonValidationException(lValidationFailBeans);
        <%=lVarName%>BO.save(pExecutionContext, l<%=lClassName%>Bean, lUserBean, pNew);
    }

    @DELETE
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "<%=lBeanMeta.getName().toLowerCase()%>-manage")
    @Path("<%=lPathString %>")
    public void delete(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest
        <%=lParamString %>) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        <%=lClassName%>Bean lFilterBean = new <%=lClassName%>Bean();
<%
for (BeanFieldMeta lBeanFieldMeta : lBeanMeta.getPrimaryList()) {
%>        lFilterBean.set<%=initCaps(lBeanFieldMeta.getName()) %>(p<%=initCaps(lBeanFieldMeta.getName()) %>);
<%
}
%>        <%=lVarName%>BO.delete(pExecutionContext, lFilterBean, lUserBean);
    }

}