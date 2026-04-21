package com.xlx.samplen.user.rest;

import groovy.json.JsonBuilder;
import groovy.json.JsonSlurper;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.inject.Singleton;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.ws.rs.Consumes;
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

import com.xlx.commonn.AuthenticationHandler;
import com.xlx.commonn.BeanMetaFactory;
import com.xlx.commonn.CommonAppConstants;
import com.xlx.commonn.CommonValidationException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.Secured;
import com.xlx.commonn.bean.BeanFieldMeta;
import com.xlx.commonn.bean.BeanFieldMeta.ValidationFailBean;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.other.bean.FileDownloadBean;
import com.xlx.commonn.user.bean.IAppUserBean;
import com.xlx.commonn.user.bean.RoleMasterBean;
import com.xlx.samplen.AppConstants;
import com.xlx.samplen.user.bean.AppUserBean;
import com.xlx.samplen.user.bo.AppUserBO;

@Singleton
@Path("/user")
public class AppUserResource {

    private AppUserBO appUserBO;
    private BeanMeta appUserBeanMeta;
	private List<String> defaultListFields, lovFields, contactFields;
	
    public AppUserResource() {
        super();
        appUserBO = new AppUserBO();
        appUserBeanMeta = BeanMetaFactory.getInstance().getBeanMeta(AppUserBean.class);
        defaultListFields = Arrays.asList(new String[]{"id","domain","loginId","password1","passwordUpdatedAt1","forcePasswordChange","status","reason","failedLoginCount","type","salutation","firstName","middleName","lastName","telephone","mobile","email"});
        lovFields = Arrays.asList(new String[]{"id","domain"});
        contactFields = Arrays.asList(new String[]{"id","loginId","salutation","firstName","middleName","lastName","telephone","mobileList","emailList"});
    }
    
    /*@GET
    @Produces(MediaType.TEXT_HTML)
    public void page(@Context HttpServletRequest pRequest, @Context HttpServletResponse pResponse
        , @QueryParam("new") Boolean pNew , @QueryParam("id") Long pId) throws Exception {
        if (pNew != null)
            pRequest.setAttribute(CommonAppConstants.PARAM_NEW, pNew);
        else if ((pId != null)) {
            Object[] lKey = new Object[]{pId};
            String lModify = new JsonBuilder(lKey).toString();
            pRequest.setAttribute(CommonAppConstants.PARAM_MODIFY, lModify);
        }
        pRequest.getRequestDispatcher("/WEB-INF/user.jsp").forward(pRequest, pResponse);
    }*/
    
    @GET
    @Produces(MediaType.TEXT_HTML)
    public void page(@Context HttpServletRequest pRequest, @Context HttpServletResponse pResponse
        , @QueryParam("new") Boolean pNew , @QueryParam("id") Long pId, @QueryParam("view") Boolean pView,
        @QueryParam("lgn") Boolean pLogin) throws Exception {
        /*if ((pView != null) && (pView.booleanValue()))
            pRequest.getRequestDispatcher("/WEB-INF/userprofile.jsp").forward(pRequest, pResponse);
        else */if ((pLogin != null) && pLogin.booleanValue())
            pRequest.getRequestDispatcher("/WEB-INF/loginpop.jsp").forward(pRequest, pResponse);
        else {
            if (pNew != null)
                pRequest.setAttribute(CommonAppConstants.PARAM_NEW, pNew);
            else if ((pId != null)) {
                Object[] lKey = new Object[]{pId};
                String lModify = new JsonBuilder(lKey).toString();
                pRequest.setAttribute(CommonAppConstants.PARAM_MODIFY, lModify);
            }
            pRequest.getRequestDispatcher("/WEB-INF/user.jsp").forward(pRequest, pResponse);
        }
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "user-view")
    @Path("/{id}")
    public String get(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest
        , @PathParam("id") Long pId) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        AppUserBean lFilterBean = new AppUserBean();
        lFilterBean.setId(pId);
        AppUserBean lAppUserBean = appUserBO.findBean(pExecutionContext, lFilterBean, (AppUserBean)lUserBean);
        return appUserBeanMeta.formatAsJson(lAppUserBean);
    }

    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Secured(secKey = "user-view")
    @Path("/all")
    public String list(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pFilter) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        JsonSlurper lJsonSlurper = new JsonSlurper();
        Map<String, Object> lMap = (Map<String, Object>)lJsonSlurper.parseText(pFilter);
        AppUserBean lFilterBean = new AppUserBean();
        appUserBeanMeta.validateAndParse(lFilterBean, lMap, null, null);

        List<String> lFields = (List<String>)lMap.get(BeanMeta.PARAM_COLUMNNAMES);
        if (lFields == null) lFields = defaultListFields;
        List<AppUserBean> lAppUserList = appUserBO.findList(pExecutionContext, lFilterBean, null, lUserBean);

        List<Object[]> lResults = new ArrayList<Object[]>();
        for (AppUserBean lAppUserBean : lAppUserList) {
            lResults.add(appUserBeanMeta.formatAsArray(lAppUserBean, null, lFields, true));            
        }
        return new JsonBuilder(lResults).toString();
    }

    @POST
    @Produces("text/csv")
    @Secured(secKey = "user-view")
    @Path("/all")
    public Response listCsv(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pFilter) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        JsonSlurper lJsonSlurper = new JsonSlurper();
        Map<String, Object> lMap = (Map<String, Object>)lJsonSlurper.parseText(pFilter);
        AppUserBean lFilterBean = new AppUserBean();
        appUserBeanMeta.validateAndParse(lFilterBean, lMap, null, null);

        List<String> lFields = (List<String>)lMap.get(BeanMeta.PARAM_COLUMNNAMES);
        if (lFields == null) lFields = defaultListFields;
        List<AppUserBean> lAppUserList = appUserBO.findList(pExecutionContext, lFilterBean, null, lUserBean);

        return new FileDownloadBean("Users.csv", 
                appUserBeanMeta.formatBeansAsCsv(lAppUserList, null, lFields, true, true).getBytes(), null).getResponseForSendFile();
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Secured
    @Path("/all")
    public String users(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest) throws Exception {
        return lov(pExecutionContext, pRequest, null);
    }
    
    private String lov(ExecutionContext pExecutionContext, HttpServletRequest pRequest, String pDomain) throws Exception {
        IAppUserBean lUserBean = AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        AppUserBean lFilterBean = new AppUserBean();
        lFilterBean.setDomain(pDomain);
        List<AppUserBean> lAppUserList = appUserBO.findList(pExecutionContext, lFilterBean, null, lUserBean);
        List<Map<String, Object>> lResults = new ArrayList<Map<String, Object>>();
        for (AppUserBean lAppUserBean : lAppUserList) {
            Map<String, Object> lData = new HashMap<String, Object>();
            lData.put(BeanFieldMeta.JSONKEY_VALUE, lAppUserBean.getId());
            lData.put(BeanFieldMeta.JSONKEY_TEXT, lAppUserBean.getLoginId());
            lResults.add(lData);
        }
        return new JsonBuilder(lResults).toString();
    }

    @POST
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "user-manage")
    public void insert(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pMessage) throws Exception {
        save(pExecutionContext, pRequest, pMessage, true);
    }

    @PUT
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    @Secured(secKey = "user-manage")
    public void update(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pMessage) throws Exception {
        save(pExecutionContext, pRequest, pMessage, false);
    }
    
    private void save(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
        String pMessage, boolean pNew) throws Exception {
        AppUserBean lUserBean = (AppUserBean)AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        AppUserBean lAppUserBean = new AppUserBean();
        List<ValidationFailBean> lValidationFailBeans = appUserBeanMeta.validateAndParse(lAppUserBean, 
            pMessage, pNew ? BeanMeta.FIELDGROUP_INSERT : BeanMeta.FIELDGROUP_UPDATE, null);
        if ((lValidationFailBeans != null) && (lValidationFailBeans.size() > 0))
            throw new CommonValidationException(lValidationFailBeans);
        appUserBO.save(pExecutionContext, lAppUserBean, lUserBean, pNew);
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Path("/reset2FA/{id}")
    @Secured(secKey = "user-manage")
    public void reset2FA(@Context ExecutionContext pExecutionContext, 
            @Context HttpServletRequest pRequest, @PathParam("id") Long pId) throws Exception {
        AppUserBean lUserBean = (AppUserBean)AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        appUserBO.reset2FA(pExecutionContext, pId, lUserBean);
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Path("/resetpass/{id}")
    @Secured(secKey = "user-manage")
    public void resetPass(@Context ExecutionContext pExecutionContext, 
            @Context HttpServletRequest pRequest, @PathParam("id") Long pId, @QueryParam("pass") String pPassword) throws Exception {
        AppUserBean lUserBean = (AppUserBean)AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        appUserBO.resetPassword(pExecutionContext, pId, pPassword, lUserBean);
    }
    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Path("/roles")
    @Secured(secKey = "user-view")
    public String roles(@Context ExecutionContext pExecutionContext, @Context HttpServletRequest pRequest, 
            @QueryParam("domain") String pDomain, @QueryParam("type") Long pType) throws Exception {
        List<Map<String, Object>> lResults = new ArrayList<Map<String, Object>>();
        AppUserBean lUserBean = (AppUserBean)AuthenticationHandler.getInstance().getLoggedInUserBean(pRequest);
        if (!AppConstants.DOMAIN_PLATFORM.equals(lUserBean.getDomain()))
            pDomain = lUserBean.getDomain();
        List<RoleMasterBean> lRoleMasterBeans = appUserBO.getRoles(pExecutionContext, pDomain, pType);
        RoleMasterBean lRoleMasterBean = null;
        for (int lPtr=0; lPtr<lRoleMasterBeans.size(); lPtr++)
        {
            lRoleMasterBean = (RoleMasterBean)lRoleMasterBeans.get(lPtr);
            Map<String, Object> lData = new HashMap<String, Object>();
            lData.put(BeanFieldMeta.JSONKEY_VALUE, lRoleMasterBean.getId());
            lData.put(BeanFieldMeta.JSONKEY_TEXT, lRoleMasterBean.getName());
            lResults.add(lData);
        }
        return new JsonBuilder(lResults).toString();    
    }
}