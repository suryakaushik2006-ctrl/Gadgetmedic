package com.xlx.samplen.test.bo;

import java.sql.Connection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.xlx.common.base.FileParameter;
import com.xlx.commonn.CommonBusinessException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.GenericDAO;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.bo.FileUploadHelper;
import com.xlx.commonn.user.bean.IAppUserBean;
import com.xlx.samplen.test.bean.PersonBean;
import com.xlx.samplen.test.bean.PersonHobbyBean;

public class PersonBO {
    
    private GenericDAO<PersonBean> personDAO;
    private GenericDAO<PersonHobbyBean> personHobbyDAO;

    public PersonBO() {
        super();
        personDAO = new GenericDAO<PersonBean>(PersonBean.class);
        personHobbyDAO = new GenericDAO<PersonHobbyBean>(PersonHobbyBean.class);
    }
    
    public PersonBean findBean(ExecutionContext pExecutionContext, 
        PersonBean pFilterBean) throws Exception {
        PersonBean lPersonBean = personDAO.findByPrimaryKeyUsingPrepared(pExecutionContext.getConnection(), pFilterBean);
        if (lPersonBean == null) 
            throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
        PersonHobbyBean lFilterBean = new PersonHobbyBean();
        lFilterBean.setPerId(lPersonBean.getId());
        List<PersonHobbyBean> lList = personHobbyDAO.findListUsingPrepared(pExecutionContext.getConnection(), lFilterBean, (String)null);
        lPersonBean.setHobbyList(lList);
        return lPersonBean;
    }
    
    public List<PersonBean> findList(ExecutionContext pExecutionContext, PersonBean pFilterBean, 
        List<String> pColumnList, IAppUserBean pUserBean) throws Exception {
        return personDAO.findListUsingPrepared(pExecutionContext.getConnection(), pFilterBean, pColumnList);
    }
    
    public void save(ExecutionContext pExecutionContext, PersonBean pPersonBean, Map<String,FileParameter> pFileParameterMap,
    		IAppUserBean pUserBean, 
        boolean pNew) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();
        PersonBean lOldPersonBean = null;
        if (!pNew) {
            lOldPersonBean = findBean(pExecutionContext, pPersonBean);
            if (personDAO.getBeanMeta().equalBean(lOldPersonBean, pPersonBean, BeanMeta.FIELDGROUP_UPDATE, null) 
            		&& pFileParameterMap.isEmpty())
                throw new CommonBusinessException(CommonBusinessException.NO_CHANGE);
        }
        if (pFileParameterMap.containsKey("photo")) {
        	String lFileName = FileUploadHelper.uploadFile(pFileParameterMap.get("photo"), "PERSONPHOTO");
        	pPersonBean.setPhoto(lFileName);
        }

        Map<Long, PersonHobbyBean> lOldMap = new HashMap<Long, PersonHobbyBean>();
        if (pNew) {
            pPersonBean.setRecordCreator(pUserBean.getId());
            personDAO.insertUsingPrepared(lConnection, pPersonBean);
        } else {
            pPersonBean.setRecordUpdator(pUserBean.getId());
            if (personDAO.updateUsingPrepared(lConnection, pPersonBean, BeanMeta.FIELDGROUP_UPDATE) == 0)
                throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
            // save hobbies;
            if (lOldPersonBean.getHobbyList() != null) {
                for (PersonHobbyBean lPersonHobbyBean : lOldPersonBean.getHobbyList()) {
                    lOldMap.put(lPersonHobbyBean.getId(), lPersonHobbyBean);
                }
            }
        }
        if (pPersonBean.getHobbyList() != null) {
        	int lIdx = 0;
            for (PersonHobbyBean lPersonHobbyBean : pPersonBean.getHobbyList()) {
            	PersonHobbyBean lOldPersonHobbyBean = null;
            	if (lPersonHobbyBean.getId() != null) {
            		lOldPersonHobbyBean = lOldMap.remove(lPersonHobbyBean.getId());
                    if (lOldPersonHobbyBean == null)
                        throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
            	}
            	FileParameter lFileParameter = pFileParameterMap.get("hobbyList-document-" + lIdx++);
                if (lFileParameter != null) {
                	String lFileName = FileUploadHelper.uploadFile(lFileParameter, "PERSONPHOTO");
                	lPersonHobbyBean.setDocument(lFileName);
                }
                if (lPersonHobbyBean.getId() == null) {
                    lPersonHobbyBean.setPerId(pPersonBean.getId());
                    lPersonHobbyBean.setRecordCreator(pUserBean.getId());
                    personHobbyDAO.insertUsingPrepared(lConnection, lPersonHobbyBean);
                } else {
                    if (!personHobbyDAO.getBeanMeta().equalBean(lPersonHobbyBean, lOldPersonHobbyBean, BeanMeta.FIELDGROUP_UPDATE, null)) {
                        lPersonHobbyBean.setRecordUpdator(pUserBean.getId());
                        personHobbyDAO.updateUsingPrepared(lConnection, lPersonHobbyBean, BeanMeta.FIELDGROUP_UPDATE);
                    }
                }
            }
        }
        if (!lOldMap.isEmpty()) {
            for (PersonHobbyBean lPersonHobbyBean : lOldMap.values()) {
                lPersonHobbyBean.setRecordUpdator(pUserBean.getId());
                personHobbyDAO.deleteUsingPrepared(lConnection, lPersonHobbyBean);
            }
        }

        pExecutionContext.commitAndDispose();
    }
    
    public void delete(ExecutionContext pExecutionContext, PersonBean pFilterBean, 
        IAppUserBean pUserBean) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();

        PersonBean lPersonBean = findBean(pExecutionContext, pFilterBean);
        lPersonBean.setRecordUpdator(pUserBean.getId());
        personDAO.deleteUsingPrepared(lConnection, lPersonBean);        


        pExecutionContext.commitAndDispose();
    }
    
}
