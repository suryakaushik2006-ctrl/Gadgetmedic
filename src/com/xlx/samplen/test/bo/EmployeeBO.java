
package com.xlx.samplen.test.bo;

import java.sql.Connection;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.xlx.samplen.test.bean.EmployeeBean;

import com.xlx.commonn.CommonBusinessException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.GenericDAO;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.user.bean.IAppUserBean;

public class EmployeeBO {

	public static final Logger logger = LoggerFactory.getLogger(EmployeeBO.class);
    
    private GenericDAO<EmployeeBean> employeeDAO;

    public EmployeeBO() {
        super();
        employeeDAO = new GenericDAO<EmployeeBean>(EmployeeBean.class);
    }
    
    public EmployeeBean findBean(ExecutionContext pExecutionContext, 
        EmployeeBean pFilterBean) throws Exception {
        EmployeeBean lEmployeeBean = employeeDAO.findByPrimaryKey(pExecutionContext.getConnection(), pFilterBean);
        if (lEmployeeBean == null) 
            throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
  
        return lEmployeeBean;
    }
    
    public List<EmployeeBean> findList(ExecutionContext pExecutionContext, EmployeeBean pFilterBean, 
        List<String> pColumnList, IAppUserBean pUserBean) throws Exception {
        return employeeDAO.findList(pExecutionContext.getConnection(), pFilterBean, pColumnList);
    }
    
    public void save(ExecutionContext pExecutionContext, EmployeeBean pEmployeeBean, IAppUserBean pUserBean, 
        boolean pNew) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();
        EmployeeBean lOldEmployeeBean = null;
        if (pNew) {

            pEmployeeBean.setRecordCreator(pUserBean.getId());
            employeeDAO.insert(lConnection, pEmployeeBean);
        } else {
            lOldEmployeeBean = findBean(pExecutionContext, pEmployeeBean);
            

            pEmployeeBean.setRecordUpdator(pUserBean.getId());
            if (employeeDAO.update(lConnection, pEmployeeBean, BeanMeta.FIELDGROUP_UPDATE) == 0)
                throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
        }

        pExecutionContext.commitAndDispose();
    }
    
    public void delete(ExecutionContext pExecutionContext, EmployeeBean pFilterBean, 
        IAppUserBean pUserBean) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();

        EmployeeBean lEmployeeBean = findBean(pExecutionContext, pFilterBean);
        lEmployeeBean.setRecordUpdator(pUserBean.getId());
        employeeDAO.delete(lConnection, lEmployeeBean);        


        pExecutionContext.commitAndDispose();
    }
    
}
