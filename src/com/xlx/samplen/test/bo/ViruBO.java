
package com.xlx.samplen.test.bo;

import java.sql.Connection;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.xlx.samplen.test.bean.ViruBean;

import com.xlx.commonn.CommonBusinessException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.GenericDAO;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.user.bean.IAppUserBean;

public class ViruBO {

	public static final Logger logger = LoggerFactory.getLogger(ViruBO.class);
    
    private GenericDAO<ViruBean> viruDAO;

    public ViruBO() {
        super();
        viruDAO = new GenericDAO<ViruBean>(ViruBean.class);
    }
    
    public ViruBean findBean(ExecutionContext pExecutionContext, 
        ViruBean pFilterBean) throws Exception {
        ViruBean lViruBean = viruDAO.findByPrimaryKey(pExecutionContext.getConnection(), pFilterBean);
        if (lViruBean == null) 
            throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
  
        return lViruBean;
    }
    
    public List<ViruBean> findList(ExecutionContext pExecutionContext, ViruBean pFilterBean, 
        List<String> pColumnList, IAppUserBean pUserBean) throws Exception {
        return viruDAO.findList(pExecutionContext.getConnection(), pFilterBean, pColumnList);
    }
    
    public void save(ExecutionContext pExecutionContext, ViruBean pViruBean, IAppUserBean pUserBean, 
        boolean pNew) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();
        ViruBean lOldViruBean = null;
        if (pNew) {

            viruDAO.insert(lConnection, pViruBean);
        } else {
            lOldViruBean = findBean(pExecutionContext, pViruBean);
            

            if (viruDAO.update(lConnection, pViruBean, BeanMeta.FIELDGROUP_UPDATE) == 0)
                throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
        }

        pExecutionContext.commitAndDispose();
    }
    
    public void delete(ExecutionContext pExecutionContext, ViruBean pFilterBean, 
        IAppUserBean pUserBean) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();

        ViruBean lViruBean = findBean(pExecutionContext, pFilterBean);
        viruDAO.delete(lConnection, lViruBean);        


        pExecutionContext.commitAndDispose();
    }
    
}
