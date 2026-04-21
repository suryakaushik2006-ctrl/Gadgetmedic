package com.xlx.samplen.test.rest;

import java.io.UncheckedIOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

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
import javax.ws.rs.container.AsyncResponse;
import javax.ws.rs.container.Suspended;
import javax.ws.rs.core.Context;
import javax.ws.rs.core.MediaType;
import javax.ws.rs.core.Response;
import javax.ws.rs.core.StreamingOutput;
import javax.ws.rs.core.Response.ResponseBuilder;

import org.apache.commons.lang.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.xlx.commonn.AuthenticationHandler;
import com.xlx.commonn.BeanMetaFactory;
import com.xlx.commonn.CommonAppConstants;
import com.xlx.commonn.CommonValidationException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.OtpRequired;
import com.xlx.commonn.ResultSetListener;
import com.xlx.commonn.Secured;
import com.xlx.commonn.bean.BeanFieldMeta;
import com.xlx.commonn.bean.BeanFieldMeta.ValidationFailBean;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.bean.MultipartRequestWrapperBean;
import com.xlx.commonn.other.bean.FileDownloadBean;
import com.xlx.commonn.report.ReportConvertorFactory;
import com.xlx.commonn.report.stream.IStreamingReportBuilder;
import com.xlx.commonn.report.stream.IStreamingReportConvertor;
import com.xlx.commonn.report.stream.StreamingReportConvertorFactory;
import com.xlx.commonn.user.bean.IAppUserBean;
import com.xlx.samplen.test.bean.LocationBean;
import com.xlx.samplen.test.bo.LocationBO;

import groovy.json.JsonBuilder;
import groovy.json.JsonSlurper;

@Path("/location")
public class LocationResource {
	
	public static final Logger logger = LoggerFactory.getLogger(LocationResource.class);

    private LocationBO locationBO;
    private BeanMeta locationBeanMeta;
	private List<String> defaultListFields, lovFields, keyFields;
	
    public LocationResource() {
        super();
        locationBO = new LocationBO();
        locationBeanMeta = BeanMetaFactory.getInstance().getBeanMeta(LocationBean.class);
        defaultListFields = Arrays.asList(new String[]{"code","name","city"});
        lovFields = Arrays.asList(new String[]{"code","name","city"});
        keyFields = Arrays.asList(new String[]{"code"});
    }
    
    @GET
    @Produces(MediaType.TEXT_HTML)
    public void page(@Context HttpServletRequest pRequest, @Context HttpServletResponse pResponse
        , @QueryParam("new") Boolean pNew , @QueryParam("code") String pCode, @QueryParam("lov") String pLov) throws Exception {
    	if (StringUtils.isNotBlank(pLov)) {
    		pRequest.setAttribute(CommonAppConstants.ATTR_BEANMETA, locationBeanMeta);
    		pRequest.setAttribute(CommonAppConstants.ATTR_LOVFIELDS, lovFields);
    		pRequest.setAttribute(CommonAppConstants.ATTR_KEYFIELDS, keyFields);
    		pRequest.setAttribute(CommonAppConstants.ATTR_RESOURCE, "location");
    		pRequest.getRequestDispatcher("/WEB-INF/lov.jsp").forward(pRequest, pResponse);
    	} else {
	        if (pNew != null)
	            pRequest.setAttribute(CommonAppConstants.PARAM_NEW, pNew);
	        else if ((pCode != null)) {
	            Object[] lKey = new Object[]{pCode};
	            String lModify = new JsonBuilder(lKey).toString();
	            pRequest.setAttribute(CommonAppConstants.PARAM_MODIFY, lModify);
	        }
	        pRequest.getRequestDispatcher("/WEB-INF/location.jsp").forward(pRequest, pResponse);
    	}
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "location-view")
    @Path("/{code}")
    public String get(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest
        , @PathParam("code") String pCode) throws Exception {
        LocationBean lFilterBean = new LocationBean();
        lFilterBean.setCode(pCode);
        LocationBean lLocationBean = locationBO.findBean(pExecutionContext, lFilterBean);
        return locationBeanMeta.formatAsJson(lLocationBean);
    }

    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Secured(secKey = "location-view")
    @Path("/all")
    public String list(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pFilter) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        JsonSlurper lJsonSlurper = new JsonSlurper();
        Map<String, Object> lMap = (Map<String, Object>)lJsonSlurper.parseText(pFilter);
        LocationBean lFilterBean = new LocationBean();
        locationBeanMeta.validateAndParse(lFilterBean, lMap, null, null);

        List<String> lFields = (List<String>)lMap.get(BeanMeta.PARAM_COLUMNNAMES);
        if (lFields == null) lFields = defaultListFields;
        List<LocationBean> lLocationList = locationBO.findList(pExecutionContext, lFilterBean, lFields, lUserBean);

        List<Object[]> lResults = new ArrayList<Object[]>();
        for (LocationBean lLocationBean : lLocationList) {
            lResults.add(locationBeanMeta.formatAsArray(lLocationBean, null, lFields, true));            
        }
        return new JsonBuilder(lResults).toString();
    }

    @POST
    @Produces("text/csv")
    @Secured(secKey = "location-view")
    @Path("/all")
    public Response listCsv(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pFilter) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        JsonSlurper lJsonSlurper = new JsonSlurper();
        Map<String, Object> lMap = (Map<String, Object>)lJsonSlurper.parseText(pFilter);
        LocationBean lFilterBean = new LocationBean();
        locationBeanMeta.validateAndParse(lFilterBean, lMap, null, null);

        List<String> lFields = (List<String>)lMap.get(BeanMeta.PARAM_COLUMNNAMES);
        if (lFields == null) lFields = defaultListFields;
        List<LocationBean> lMemberBankDetailList = locationBO.findList(pExecutionContext, lFilterBean, lFields, lUserBean);

        return new FileDownloadBean("Locations.csv", 
                locationBeanMeta.formatBeansAsCsv(lMemberBankDetailList, null, lFields, true, 
                		true, new String[]{"Location Code","Location Name","Location City"}).getBytes(), null).getResponseForSendFile();
    }

    @POST
    @Secured(secKey = "location-view")
    @Path("/download/{format}")
    public Response download(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pFilter, @PathParam("format") ReportConvertorFactory.DownloadFormat pFormat) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        JsonSlurper lJsonSlurper = new JsonSlurper();
        Map<String, Object> lMap = (Map<String, Object>)lJsonSlurper.parseText(pFilter);
        LocationBean lFilterBean = new LocationBean();
        locationBeanMeta.validateAndParse(lFilterBean, lMap, null, null);

        List<String> lFields = (List<String>)lMap.get(BeanMeta.PARAM_COLUMNNAMES);
        if (lFields == null) lFields = defaultListFields;
        List<LocationBean> lMemberBankDetailList = locationBO.findList(pExecutionContext, lFilterBean, lFields, lUserBean);
        
        FileDownloadBean lFileDownloadBean = ReportConvertorFactory.getInstance().convertData(locationBeanMeta.formatBeansAsList(lMemberBankDetailList, null, 
        		lFields, true), "Locations", locationBeanMeta.getFieldLabelList(null, lFields).toArray(new String[0]), pFormat);
        
        return lFileDownloadBean.getResponseForSendFile();
    }
    
    @POST
    @Secured(secKey = "location-view")
    @Path("/downloadnew/{format}")
    public void download(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pFilter, @PathParam("format") ReportConvertorFactory.DownloadFormat pFormat, @Suspended final AsyncResponse pAsyncResponse) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        JsonSlurper lJsonSlurper = new JsonSlurper();
        Map<String, Object> lMap = (Map<String, Object>)lJsonSlurper.parseText(pFilter);
        LocationBean lFilterBean = new LocationBean();
        locationBeanMeta.validateAndParse(lFilterBean, lMap, null, null);

        List<String> lFields = (List<String>)lMap.get(BeanMeta.PARAM_COLUMNNAMES);
        if (lFields == null) lFields = defaultListFields;
        
        final List<String> lFieldsF = lFields;
        //New Changes
        String[] lHeaders = locationBeanMeta.getFieldLabelList(null, lFields).toArray(new String[0]);
        String lFileName = "Locations";
        ExecutorService service = Executors.newSingleThreadExecutor(); 
    	service.submit(() -> {
			IStreamingReportBuilder lBuilder = StreamingReportConvertorFactory.getInstance().getBuilder(pFormat);
			final StreamingOutput lStreamingOutput = (pOut) ->{
				IStreamingReportConvertor lConverter = lBuilder.newStreamingReportBuilder(pOut);
				try {
					lConverter.addHeaders(lHeaders);
					locationBO.findList(pExecutionContext, lFilterBean, lFieldsF, lUserBean, (pBean,pIndex)->{
						try {
							Object[] lData = locationBeanMeta.formatAsArray(pBean, null, lFieldsF, true);
							lConverter.addData(lData);
						} catch (Exception pException) {
							logger.debug("err",pException);
    					}
					});
					lConverter.build();
				} catch (Exception pException) {
					logger.debug("err",pException);
				}
			};
			ResponseBuilder lResponseBuilder = Response.ok(lStreamingOutput)
					.header("content-disposition", "attachment; filename = "+lFileName+"."+lBuilder.getExtention())
					.header("Content-Type", lBuilder.getMediaType());
			pAsyncResponse.resume(lResponseBuilder.build());
		});
        
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Secured
    @Path("/all")
    public String lov(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        List<LocationBean> lLocationList = locationBO.findList(pExecutionContext, null, lovFields, lUserBean);
        List<Map<String, Object>> lResults = new ArrayList<Map<String, Object>>();
        for (LocationBean lLocationBean : lLocationList) {
            Map<String, Object> lData = new HashMap<String, Object>();
            lData.put(BeanFieldMeta.JSONKEY_VALUE, lLocationBean.getCode());
            lData.put(BeanFieldMeta.JSONKEY_TEXT, lLocationBean.getName());
            lResults.add(lData);
        }
        return new JsonBuilder(lResults).toString();
    }

    @POST
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "location-manage")
    public void insert(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest 
        ) throws Exception {
        save(pExecutionContext, pRequest, true);
    }

    @PUT
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "location-manage")
    //@OtpRequired
    public void update(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest) throws Exception {
        save(pExecutionContext, pRequest, false);
    }
    
    private void save(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        boolean pNew) throws Exception {
    	MultipartRequestWrapperBean lMultipartRequestWrapperBean = MultipartRequestWrapperBean.getMultiplartRequestParameters(pRequest);
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        LocationBean lLocationBean = new LocationBean();
        List<ValidationFailBean> lValidationFailBeans = locationBeanMeta.validateAndParse(lLocationBean, 
        		lMultipartRequestWrapperBean.getTextData(), pNew ? BeanMeta.FIELDGROUP_INSERT : BeanMeta.FIELDGROUP_UPDATE, null);
        if ((lValidationFailBeans != null) && (lValidationFailBeans.size() > 0))
            throw new CommonValidationException(lValidationFailBeans);
        locationBO.save(pExecutionContext, lLocationBean, lMultipartRequestWrapperBean.getFileParameterMap(), lUserBean, pNew);
    }

    @DELETE
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "location-manage")
    @Path("/{code}")
    public void delete(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest
        , @PathParam("code") String pCode) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        LocationBean lFilterBean = new LocationBean();
        lFilterBean.setCode(pCode);
        locationBO.delete(pExecutionContext, lFilterBean, lUserBean);
    }

}