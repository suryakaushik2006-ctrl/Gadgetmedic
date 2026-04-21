package com.xlx.samplen.user.bo;

import java.sql.Connection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.commons.lang.StringUtils;

import com.xlx.common.memdb.MemoryDBConnection;
import com.xlx.common.memdb.MemoryDBManager;
import com.xlx.common.memdb.MemoryTable;
import com.xlx.common.registry.RegistryHelper;
import com.xlx.common.utilities.CommonUtilities;
import com.xlx.commonn.AuthenticationHandler;
import com.xlx.commonn.BeanMetaFactory;
import com.xlx.commonn.CommonAppConstants;
import com.xlx.commonn.CommonBusinessException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.GenericDAO;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.user.AccessControlHelper;
import com.xlx.commonn.user.bean.IAppUserBean;
import com.xlx.commonn.user.bean.IAppUserBean.Status;
import com.xlx.commonn.user.bean.RoleMasterBean;
import com.xlx.samplen.AppConstants;
import com.xlx.samplen.user.bean.AppUserBean;
import com.xlx.samplen.user.bean.AppUserBean.Type;

public class AppUserBO {
    
    private GenericDAO<AppUserBean> appUserDAO;

    public AppUserBO() {
        super();
        appUserDAO = new GenericDAO<AppUserBean>(AppUserBean.class);
    }
    
    public AppUserBean findBean(ExecutionContext pExecutionContext, 
        AppUserBean pFilterBean, AppUserBean pAppUserBean) throws Exception {
        AppUserBean lAppUserBean = appUserDAO.findByPrimaryKeyUsingPrepared(pExecutionContext.getConnection(), pFilterBean);
        if (lAppUserBean == null) 
            throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
        if (!AppConstants.DOMAIN_PLATFORM.equals(pAppUserBean.getDomain())){
            if (!lAppUserBean.getDomain().equals(pAppUserBean.getDomain()))
                throw new CommonBusinessException(CommonBusinessException.ACCESS_DENIED);
            if ((pAppUserBean.getType() != AppUserBean.Type.Admin) && !pAppUserBean.getId().equals(lAppUserBean.getId()))
                throw new CommonBusinessException(CommonBusinessException.ACCESS_DENIED);
        }
  
        return lAppUserBean;
    }
    
    public List<AppUserBean> findList(ExecutionContext pExecutionContext, AppUserBean pFilterBean, 
        List<String> pColumnList, IAppUserBean pUserBean) throws Exception {
    	AppUserBean lLoggedInUser = (AppUserBean)pUserBean;
        if (lLoggedInUser.getType() != AppUserBean.Type.Admin)
            throw new CommonBusinessException(CommonBusinessException.ACCESS_DENIED);
        if (!AccessControlHelper.getInstance().getAccessRuleDefiner().isPlatformAdmin(lLoggedInUser))
        	pFilterBean.setDomain(lLoggedInUser.getDomain());
        return appUserDAO.findListUsingPrepared(pExecutionContext.getConnection(), pFilterBean, pColumnList);
    }
    
    public void save(ExecutionContext pExecutionContext, AppUserBean pAppUserBean, AppUserBean pUserBean, 
        boolean pNew) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();
        MemoryDBConnection lMemoryDBConnection = pExecutionContext.getMemoryDBConnection();
        AppUserBean lOldAppUserBean = null;
        if (pNew) {
            checkUserExists(pExecutionContext, pAppUserBean);
        	pAppUserBean.setPassword1(CommonUtilities.encryptSHA(pAppUserBean.getPassword1()));
            pAppUserBean.setRecordCreator(pUserBean.getId());
            checkAccess(pAppUserBean, pUserBean);
            appUserDAO.insertUsingPrepared(lConnection, pAppUserBean);
            appUserDAO.insertAuditUsingPrepared(lConnection, pAppUserBean, GenericDAO.AuditAction.Insert, pUserBean.getId());
            lMemoryDBConnection.addRow(IAppUserBean.ENTITY_NAME, pAppUserBean);
        } else {
            lOldAppUserBean = findBean(pExecutionContext, pAppUserBean, pUserBean);
            if (!pAppUserBean.getPassword1().equals(lOldAppUserBean.getPassword1()))
            	pAppUserBean.setPassword1(CommonUtilities.encryptSHA(pAppUserBean.getPassword1()));
            BeanMeta lBeanMeta = BeanMetaFactory.getInstance().getBeanMeta(AppUserBean.class);
            pAppUserBean.setRecordUpdator(pUserBean.getId());
            lBeanMeta.copyBean(pAppUserBean, lOldAppUserBean, BeanMeta.FIELDGROUP_UPDATE, null);
            checkAccess(lOldAppUserBean, pUserBean);
            if (appUserDAO.updateUsingPrepared(lConnection, lOldAppUserBean, BeanMeta.FIELDGROUP_UPDATE) == 0)
                throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
            appUserDAO.insertAuditUsingPrepared(lConnection, lOldAppUserBean, GenericDAO.AuditAction.Update, pUserBean.getId());
            lMemoryDBConnection.deleteRow(IAppUserBean.ENTITY_NAME, IAppUserBean.f_Id, lOldAppUserBean);
            lMemoryDBConnection.addRow(IAppUserBean.ENTITY_NAME, lOldAppUserBean);
        }
        
        pExecutionContext.commitAndDispose();
    }
    
    public void reset2FA(ExecutionContext pExecutionContext, Long pId, AppUserBean pUserBean) throws Exception {
        Map<String, Object> lMap = new HashMap<String, Object>();
        lMap.put("id", pId);
        AppUserBean lAppUserBean = (AppUserBean)AuthenticationHandler.getInstance().getUserDataSource().getUserBean(pExecutionContext, pId);
        checkAccess(lAppUserBean, pUserBean);
        AuthenticationHandler.getInstance().updateSecuritySettings(pExecutionContext, lAppUserBean, lMap);
    }
    
    public void resetPassword(ExecutionContext pExecutionContext, Long pId, String pPassword, AppUserBean pUserBean) throws Exception {
        pExecutionContext.setAutoCommit(false);
        AppUserBean lAppUserBean = (AppUserBean)AuthenticationHandler.getInstance().getUserDataSource().getUserBean(pExecutionContext, pId);
        checkAccess(lAppUserBean, pUserBean);
        String lPassword = pPassword;
        if (StringUtils.isBlank(lPassword)) {
            lPassword = RegistryHelper.getInstance().getString(AppConstants.REGISTRY_DEFAULTPASSWORD);
            if (StringUtils.isBlank(lPassword))
                lPassword = "msei@123";
        }
        lAppUserBean.setPassword1(CommonUtilities.encryptSHA(lPassword));
        lAppUserBean.setForcePasswordChange(CommonAppConstants.YesNo.Yes);
        AuthenticationHandler.getInstance().getUserDataSource().updateUserBean(pExecutionContext, lAppUserBean, IAppUserBean.FIELDGROUP_PASSWORD);
        pExecutionContext.commitAndDispose();
    }
    
    public void checkUserExists(ExecutionContext pExecutionContext, AppUserBean pAppUserBean) throws Exception {
        IAppUserBean lAppUserBean = AuthenticationHandler.getInstance().getUserDataSource().getUserBean(pExecutionContext, 
                pAppUserBean.getDomain(), pAppUserBean.getLoginId());
        if (lAppUserBean != null)
            throw new CommonBusinessException("Login Id already in use");
    }
    
    public void checkAccess(AppUserBean pAppUserBean, AppUserBean pLoggedInUserBean) throws Exception {
    	if (!AccessControlHelper.getInstance().getAccessRuleDefiner().isPlatformAdmin(pLoggedInUserBean)) {
            if (pLoggedInUserBean.getType() == AppUserBean.Type.Admin) {
                if (!pLoggedInUserBean.getDomain().equals(pAppUserBean.getDomain()))
                    throw new CommonBusinessException(CommonBusinessException.ACCESS_DENIED);
                else if ((pAppUserBean.getType() == Type.Admin) && (pAppUserBean.getRecordVersion() == null)) // cannot create admin
                    throw new CommonBusinessException(CommonBusinessException.ACCESS_DENIED);
                else if ((pAppUserBean.getId() != null) && pAppUserBean.getId().equals(pLoggedInUserBean.getId()))
                    throw new CommonBusinessException(CommonBusinessException.ACCESS_DENIED); // self update not allowed
            } else
                throw new CommonBusinessException(CommonBusinessException.ACCESS_DENIED);
        }
    }
    
    public List<RoleMasterBean> getRoles(ExecutionContext pExecutionContext, String pDomain, Long pType) throws Exception {
        AppUserBean lAppUserBean = new AppUserBean();
        lAppUserBean.setDomain(pDomain);
        lAppUserBean.setType(AppUserBean.Type.Admin.getCode().equals(pType)?AppUserBean.Type.Admin:AppUserBean.Type.User);
        String[] lUserTypes = (String[])lAppUserBean.getUserTypes().toArray(new String[0]);
        return AccessControlHelper.getInstance().getRoleList(lUserTypes);
    }

}
