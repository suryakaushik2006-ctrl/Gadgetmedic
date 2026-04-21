package com.xlx.samplen.test.bo;

import java.sql.Connection;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.xlx.commonn.CommonBusinessException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.GenericDAO;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.user.bean.IAppUserBean;
import com.xlx.samplen.test.bean.CountryMasterBean;
import com.xlx.samplen.test.bean.CountryStateBean;

public class CountryMasterBO {

	public static final Logger logger = LoggerFactory.getLogger(CountryMasterBO.class);
    
    private GenericDAO<CountryMasterBean> countryMasterDAO;
    private GenericDAO<CountryStateBean> countryStateDAO;

    public CountryMasterBO() {
        super();
        countryMasterDAO = new GenericDAO<CountryMasterBean>(CountryMasterBean.class);
        countryStateDAO = new GenericDAO<CountryStateBean>(CountryStateBean.class);
    }
    
    public CountryMasterBean findBean(ExecutionContext pExecutionContext, 
        CountryMasterBean pFilterBean) throws Exception {
        CountryMasterBean lCountryMasterBean = countryMasterDAO.findByPrimaryKeyUsingPrepared(pExecutionContext.getConnection(), pFilterBean);
        if (lCountryMasterBean == null) 
            throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
        CountryStateBean lFilterBean = new CountryStateBean();
        lFilterBean.setCountryCode(lCountryMasterBean.getCode());
        lCountryMasterBean.setStateList(countryStateDAO.findListUsingPrepared(pExecutionContext.getConnection(), lFilterBean, (String)null));
        return lCountryMasterBean;
    }
    
    public List<CountryMasterBean> findList(ExecutionContext pExecutionContext, CountryMasterBean pFilterBean, 
        List<String> pColumnList, IAppUserBean pUserBean) throws Exception {
    	countryMasterDAO.findListUsingPrepared(pExecutionContext.getConnection(), pFilterBean, pColumnList);
        return countryMasterDAO.findListUsingPrepared(pExecutionContext.getConnection(), pFilterBean, pColumnList);
    }
    
    public void save(ExecutionContext pExecutionContext, CountryMasterBean pCountryMasterBean, IAppUserBean pUserBean, 
        boolean pNew) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();
        CountryMasterBean lOldCountryMasterBean = null;
        if (pNew) {

            pCountryMasterBean.setRecordCreator(pUserBean.getId());
            countryMasterDAO.insertUsingPrepared(lConnection, pCountryMasterBean);
        } else {
            lOldCountryMasterBean = findBean(pExecutionContext, pCountryMasterBean);
            

            pCountryMasterBean.setRecordUpdator(pUserBean.getId());
            if (countryMasterDAO.updateUsingPrepared(lConnection, pCountryMasterBean, BeanMeta.FIELDGROUP_UPDATE) == 0)
                throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
        }

        pExecutionContext.commitAndDispose();
    }
    
    public void delete(ExecutionContext pExecutionContext, CountryMasterBean pFilterBean, 
        IAppUserBean pUserBean) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();

        CountryMasterBean lCountryMasterBean = findBean(pExecutionContext, pFilterBean);
        lCountryMasterBean.setRecordUpdator(pUserBean.getId());
        countryMasterDAO.deleteUsingPrepared(lConnection, lCountryMasterBean);        


        pExecutionContext.commitAndDispose();
    }
    
}
