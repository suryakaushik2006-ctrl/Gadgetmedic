
package com.xlx.samplen.ajaytest.bo;

import java.sql.Connection;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.xlx.samplen.ajaytest.bean.TestBean;

import com.xlx.commonn.CommonBusinessException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.GenericDAO;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.user.bean.IAppUserBean;

public class TestBO {

	public static final Logger logger = LoggerFactory.getLogger(TestBO.class);
    
    private GenericDAO<TestBean> testDAO;

    public TestBO() {
        super();
        testDAO = new GenericDAO<TestBean>(TestBean.class);
    }
    
    public TestBean findBean(ExecutionContext pExecutionContext, 
        TestBean pFilterBean) throws Exception {
        TestBean lTestBean = testDAO.findByPrimaryKey(pExecutionContext.getConnection(), pFilterBean);
        if (lTestBean == null) 
            throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
  
        return lTestBean;
    }
    
    public List<TestBean> findList(ExecutionContext pExecutionContext, TestBean pFilterBean, 
        List<String> pColumnList, IAppUserBean pUserBean) throws Exception {
        return testDAO.findList(pExecutionContext.getConnection(), pFilterBean, pColumnList);
    }
    
    public void save(ExecutionContext pExecutionContext, TestBean pTestBean, IAppUserBean pUserBean, 
        boolean pNew) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();
        TestBean lOldTestBean = null;
        if (pNew) {

            testDAO.insert(lConnection, pTestBean);
        } else {
            lOldTestBean = findBean(pExecutionContext, pTestBean);
            

            if (testDAO.update(lConnection, pTestBean, BeanMeta.FIELDGROUP_UPDATE) == 0)
                throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
        }

        pExecutionContext.commitAndDispose();
    }
    
    public void delete(ExecutionContext pExecutionContext, TestBean pFilterBean, 
        IAppUserBean pUserBean) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();

        TestBean lTestBean = findBean(pExecutionContext, pFilterBean);
        testDAO.delete(lConnection, lTestBean);        


        pExecutionContext.commitAndDispose();
    }
    
}
