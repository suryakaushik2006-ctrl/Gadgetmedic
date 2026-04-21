package com.xlx.samplen.test.bo;

import java.sql.Connection;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

import com.xlx.common.base.FileParameter;
import com.xlx.common.registry.RegistryHelper;
import com.xlx.common.utilities.DBHelper;
import com.xlx.commonn.BeanMetaFactory;
import com.xlx.commonn.CommonBusinessException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.GenericDAO;
import com.xlx.commonn.GenericDAO.AuditAction;
import com.xlx.commonn.ResultSetListener;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.bo.FileUploadHelper;
import com.xlx.commonn.user.bean.IAppUserBean;
import com.xlx.samplen.AppConstants;
import com.xlx.samplen.test.bean.LocationBean;

public class LocationBO {
    
    private GenericDAO<LocationBean> locationDAO;

    public LocationBO() {
        super();
        locationDAO = new GenericDAO<LocationBean>(LocationBean.class);
    }
    
    public LocationBean findBean(ExecutionContext pExecutionContext, 
        LocationBean pFilterBean) throws Exception {
        LocationBean lLocationBean = locationDAO.findByPrimaryKeyUsingPrepared(pExecutionContext.getConnection(), pFilterBean);
        if (lLocationBean == null) 
            throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
  
        return lLocationBean;
    }
    
    public List<LocationBean> findList(ExecutionContext pExecutionContext, LocationBean pFilterBean, 
        List<String> pColumnList, IAppUserBean pUserBean) throws Exception {
        return locationDAO.findListUsingPrepared(pExecutionContext.getConnection(), pFilterBean, pColumnList);
    }
    
    public void findList(ExecutionContext pExecutionContext, LocationBean pFilterBean, 
            List<String> pColumnList, IAppUserBean pUserBean, ResultSetListener<LocationBean> pListener) throws Exception {
    	List<Object> lParamValues = new ArrayList<Object>();
		locationDAO.findListFromSqlUsingPrepared(pExecutionContext.getConnection(),locationDAO.getListSql(pFilterBean, pColumnList, lParamValues), lParamValues, 0, pListener);
    }
    
    public void save(ExecutionContext pExecutionContext, LocationBean pLocationBean, Map<String, FileParameter> pFileParameterMap, 
    		IAppUserBean pUserBean, boolean pNew) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();
        LocationBean lOldLocationBean = null;
        Long lAuId = pUserBean==null?Long.valueOf(0):pUserBean.getId();
        if (!pNew)
            lOldLocationBean = findBean(pExecutionContext, pLocationBean);
        FileParameter lFileParameter = pFileParameterMap==null?null:pFileParameterMap.get("document");
        if (lFileParameter != null) 
        	pLocationBean.setDocument(FileUploadHelper.setAndValidateFileName(lFileParameter, "LOCATIONDOCUMENT"));
        if (pNew) {
            pLocationBean.setRecordCreator(lAuId);
            locationDAO.insertUsingPrepared(lConnection, pLocationBean);
            locationDAO.insertAuditUsingPrepared(lConnection, pLocationBean, AuditAction.Insert, lAuId);
        } else {
            pLocationBean.setRecordUpdator(lAuId);
            if (locationDAO.updateUsingPrepared(lConnection, pLocationBean, BeanMeta.FIELDGROUP_UPDATE) == 0)
                throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
            locationDAO.getBeanMeta().copyBean(pLocationBean, lOldLocationBean, BeanMeta.FIELDGROUP_UPDATE, null);
            locationDAO.insertAuditUsingPrepared(lConnection, lOldLocationBean, AuditAction.Update, lAuId);
        }

        if (lFileParameter != null)
        	FileUploadHelper.uploadFile(lFileParameter, "LOCATIONDOCUMENT");
        pExecutionContext.commitAndDispose();
    }
    
    public void delete(ExecutionContext pExecutionContext, LocationBean pFilterBean, 
        IAppUserBean pUserBean) throws Exception {
    	
    	// sample code for registry lookup
    	Boolean lAllowLocationDelete = RegistryHelper.getInstance().getBoolean(AppConstants.REGISTRY_ALLOWLOCATIONDELETE);
    	if ((lAllowLocationDelete == null) || (lAllowLocationDelete.booleanValue() == false))
    		throw new CommonBusinessException("Location delete not allowed.");
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();

        LocationBean lLocationBean = findBean(pExecutionContext, pFilterBean);
        lLocationBean.setRecordUpdator(pUserBean.getId());
        locationDAO.deleteUsingPrepared(lConnection, lLocationBean);        

        pExecutionContext.commitAndDispose();
    }

    public static void main(String[] pArgs) throws Exception {
    	BeanMetaFactory.getInstance().createInstance(null);
    	Connection lConnection = DBHelper.getInstance().getConnection();
    	GenericDAO<LocationBean> locationDAO = new GenericDAO<LocationBean>(LocationBean.class);
    	LocationBean lFilterBean = new LocationBean();
    	lFilterBean.setCode("L1");
    	LocationBean lLocationBean = locationDAO.findByPrimaryKey(lConnection, lFilterBean);
    	String lString = locationDAO.getBeanMeta().formatBeanAsDelimited(lLocationBean, "test", null, true, "|");
    	System.out.println(lString);
    	lString = locationDAO.getBeanMeta().formatBeanAsDelimited(lLocationBean, null, 
    				Arrays.asList(new String[]{"code","name","city","recordCreator","recordCreateTime","recordUpdator","recordUpdateTime","recordVersion"}), 
    				true, "|");
    	System.out.println(lString);
    	lConnection.close();
    }
}
