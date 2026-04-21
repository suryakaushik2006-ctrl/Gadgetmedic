package com.xlx.samplen.test.rest;

import java.io.ByteArrayOutputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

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

import org.xhtmlrenderer.pdf.ITextRenderer;

import com.xlx.commonn.AuthenticationHandler;
import com.xlx.commonn.BeanMetaFactory;
import com.xlx.commonn.CommonAppConstants;
import com.xlx.commonn.CommonValidationException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.Secured;
import com.xlx.commonn.bean.BeanFieldMeta;
import com.xlx.commonn.bean.BeanFieldMeta.ValidationFailBean;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.bean.MultipartRequestWrapperBean;
import com.xlx.commonn.other.bean.FileDownloadBean;
import com.xlx.commonn.user.bean.IAppUserBean;
import com.xlx.samplen.test.bean.PersonBean;
import com.xlx.samplen.test.bo.PersonBO;
import com.xlx.samplen.user.bean.AppUserBean;

import groovy.json.JsonBuilder;
import groovy.json.JsonSlurper;

@Path("/person")
public class PersonResource {

    private PersonBO personBO;
    private BeanMeta personBeanMeta;
	private List<String> defaultListFields, lovFields;
	
    public PersonResource() {
        super();
        personBO = new PersonBO();
        personBeanMeta = BeanMetaFactory.getInstance().getBeanMeta(PersonBean.class);
        defaultListFields = Arrays.asList(new String[]{"id","salutation","firstName","middleName","lastName","photo","gender","selfEmployed","graduate","age","salary","dateOfBirth","bedTime","lastSeen","birthCity","locId","mobile"});
        lovFields = Arrays.asList(new String[]{"id","salutation"});
    }
    
    @GET
    @Produces(MediaType.TEXT_HTML)
    @Secured(secKey = {"person-view1", "person-manage"})
    public void page(@Context HttpServletRequest pRequest, @Context HttpServletResponse pResponse
        , @QueryParam("new") Boolean pNew , @QueryParam("id") Long pId) throws Exception {
        if (pNew != null)
            pRequest.setAttribute(CommonAppConstants.PARAM_NEW, pNew);
        else if ((pId != null)) {
            Object[] lKey = new Object[]{pId};
            String lModify = new JsonBuilder(lKey).toString();
            pRequest.setAttribute(CommonAppConstants.PARAM_MODIFY, lModify);
        }
        pRequest.getRequestDispatcher("/WEB-INF/person.jsp").forward(pRequest, pResponse);
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "person-view")
    @Path("/{id}")
    public String get(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest
        , @PathParam("id") Long pId) throws Exception {
        PersonBean lFilterBean = new PersonBean();
        lFilterBean.setId(pId);
        PersonBean lPersonBean = personBO.findBean(pExecutionContext, lFilterBean);
        return personBeanMeta.formatAsJson(lPersonBean);
    }

    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Secured(secKey = "person-view")
    @Path("/all")
    public String list(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pFilter) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        JsonSlurper lJsonSlurper = new JsonSlurper();
        Map<String, Object> lMap = (Map<String, Object>)lJsonSlurper.parseText(pFilter);
        PersonBean lFilterBean = new PersonBean();
        personBeanMeta.validateAndParse(lFilterBean, lMap, null, null);

        List<String> lFields = (List<String>)lMap.get(BeanMeta.PARAM_COLUMNNAMES);
        if (lFields == null); lFields = defaultListFields;
        List<PersonBean> lPersonList = personBO.findList(pExecutionContext, lFilterBean, lFields, lUserBean);

        List<Object[]> lResults = new ArrayList<Object[]>();
        for (PersonBean lPersonBean : lPersonList) {
            lResults.add(personBeanMeta.formatAsArray(lPersonBean, null, lFields, true));            
        }
        return new JsonBuilder(lResults).toString();
    }

    @POST
    @Produces("text/csv")
    @Secured(secKey = "person-view")
    @Path("/all")
    public Response listCsv(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pFilter) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        JsonSlurper lJsonSlurper = new JsonSlurper();
        Map<String, Object> lMap = (Map<String, Object>)lJsonSlurper.parseText(pFilter);
        PersonBean lFilterBean = new PersonBean();
        personBeanMeta.validateAndParse(lFilterBean, lMap, null, null);

        List<String> lFields = (List<String>)lMap.get(BeanMeta.PARAM_COLUMNNAMES);
        if (lFields == null) lFields = defaultListFields;
        List<PersonBean> lPersonList = personBO.findList(pExecutionContext, lFilterBean, lFields, lUserBean);

        return new FileDownloadBean("Person.csv", 
                personBeanMeta.formatBeansAsCsv(lPersonList, null, lFields, true, true).getBytes(), null).getResponseForSendFile();
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Secured
    @Path("/all")
    public String lov(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        List<PersonBean> lPersonList = personBO.findList(pExecutionContext, null, lovFields, lUserBean);
        List<Map<String, Object>> lResults = new ArrayList<Map<String, Object>>();
        for (PersonBean lPersonBean : lPersonList) {
            Map<String, Object> lData = new HashMap<String, Object>();
            lData.put(BeanFieldMeta.JSONKEY_VALUE, lPersonBean.getId());
            lData.put(BeanFieldMeta.JSONKEY_TEXT, lPersonBean.getSalutation());
            lResults.add(lData);
        }
        return new JsonBuilder(lResults).toString();
    }

    @POST
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "person-manage")
    public void insert(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest) throws Exception {
        save(pExecutionContext, pRequest, true);
    }

    @PUT
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "person-manage")
    public void update(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest) throws Exception {
        save(pExecutionContext, pRequest, false);
    }
    
    private void save(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        boolean pNew) throws Exception {
    	MultipartRequestWrapperBean lMultipartRequestWrapperBean = MultipartRequestWrapperBean.getMultiplartRequestParameters(pRequest);
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        PersonBean lPersonBean = new PersonBean();
        List<ValidationFailBean> lValidationFailBeans = personBeanMeta.validateAndParse(lPersonBean, 
        		lMultipartRequestWrapperBean.getTextData(), pNew ? BeanMeta.FIELDGROUP_INSERT : BeanMeta.FIELDGROUP_UPDATE, null);
        if ((lValidationFailBeans != null) && (lValidationFailBeans.size() > 0))
            throw new CommonValidationException(lValidationFailBeans);
        personBO.save(pExecutionContext, lPersonBean, lMultipartRequestWrapperBean.getFileParameterMap(), lUserBean, pNew);
    }

    @DELETE
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "person-manage")
    @Path("/{id}")
    public void delete(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest
        , @PathParam("id") Long pId) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        PersonBean lFilterBean = new PersonBean();
        lFilterBean.setId(pId);
        personBO.delete(pExecutionContext, lFilterBean, lUserBean);
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Secured
    @Path("/sportcountry/{sport}")
    public String lovSportCountry(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest
            , @PathParam("sport") String pFavSport) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        String[] lCountryList = null;
        if (PersonBean.FavSport.Cricket.getCode().equals(pFavSport))
            lCountryList = new String[]{"India","South Africa", "Australia", "England"};
        else
            lCountryList = new String[]{"Argentina","Brazil","Germany","Ghana"};
        List<Map<String, Object>> lResults = new ArrayList<Map<String, Object>>();
        for (String lCountry : lCountryList) {
            Map<String, Object> lData = new HashMap<String, Object>();
            lData.put(BeanFieldMeta.JSONKEY_VALUE, lCountry);
            lData.put(BeanFieldMeta.JSONKEY_TEXT, lCountry);
            lResults.add(lData);
        }
        return new JsonBuilder(lResults).toString();
    }

    @GET
    @Produces(MediaType.TEXT_HTML)
    @Secured
    @Path("/viewhtml/{id}")
    public void viewIssueHtml(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest
            , @Context HttpServletResponse pResponse, @PathParam("id") Long pId) throws Exception {
        AppUserBean lUserBean = (AppUserBean)AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        PersonBean lFilterBean = new PersonBean();
        lFilterBean.setId(pId);
        PersonBean lPersonBean = personBO.findBean(pExecutionContext, lFilterBean);
        pRequest.setAttribute("person", lPersonBean);
		pRequest.getRequestDispatcher("/WEB-INF/viewperson.jsp").forward(pRequest, pResponse);
    }
    
    
    @GET
    @Produces("application/x-pdf")
    @Path("/viewpdf/{id}")
    @Secured
    public Response printIssuePdf(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest
        , @PathParam("id") Long pId) throws Exception {
    	AppUserBean lUserBean = (AppUserBean)AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        ByteArrayOutputStream lByteArrayOutputStream = new ByteArrayOutputStream();
	    ITextRenderer renderer = new ITextRenderer();
	    String lUrl = "http://127.0.0.1:8181/samplen/rest/person/viewhtml/";
	    lUrl += pId;
	    lUrl += "?loginKey=" + AuthenticationHandler.getInstance().getLoginKey(pRequest);
	    renderer.setDocument(lUrl);
	    renderer.layout();
	    renderer.createPDF(lByteArrayOutputStream);
	    lByteArrayOutputStream.close();
	    return new FileDownloadBean("Person.pdf", 
                lByteArrayOutputStream.toByteArray(), null).getResponseForSendFile();
    }
    
    
}