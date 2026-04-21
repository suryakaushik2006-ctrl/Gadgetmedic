
package com.xlx.samplen.ajaytest.bo;

import java.sql.Connection;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.xlx.samplen.ajaytest.bean.DoctorBean;

import com.xlx.commonn.CommonBusinessException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.GenericDAO;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.user.bean.IAppUserBean;

public class DoctorBO {

	public static final Logger logger = LoggerFactory.getLogger(DoctorBO.class);
    
    private GenericDAO<DoctorBean> doctorDAO;

    public DoctorBO() {
        super();
        doctorDAO = new GenericDAO<DoctorBean>(DoctorBean.class);
    }
    
    public DoctorBean findBean(ExecutionContext pExecutionContext, 
        DoctorBean pFilterBean) throws Exception {
        DoctorBean lDoctorBean = doctorDAO.findByPrimaryKey(pExecutionContext.getConnection(), pFilterBean);
        if (lDoctorBean == null) 
            throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
  
        return lDoctorBean;
    }
    
    public List<DoctorBean> findList(ExecutionContext pExecutionContext, DoctorBean pFilterBean, 
        List<String> pColumnList, IAppUserBean pUserBean) throws Exception {
        return doctorDAO.findList(pExecutionContext.getConnection(), pFilterBean, pColumnList);
    }
    
    public void save(ExecutionContext pExecutionContext, DoctorBean pDoctorBean, IAppUserBean pUserBean, 
        boolean pNew) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();
        DoctorBean lOldDoctorBean = null;
        if (pNew) {

            doctorDAO.insert(lConnection, pDoctorBean);
        } else {
            lOldDoctorBean = findBean(pExecutionContext, pDoctorBean);
            

            if (doctorDAO.update(lConnection, pDoctorBean, BeanMeta.FIELDGROUP_UPDATE) == 0)
                throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
        }

        pExecutionContext.commitAndDispose();
    }
    
    public void delete(ExecutionContext pExecutionContext, DoctorBean pFilterBean, 
        IAppUserBean pUserBean) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();

        DoctorBean lDoctorBean = findBean(pExecutionContext, pFilterBean);
        doctorDAO.delete(lConnection, lDoctorBean);        


        pExecutionContext.commitAndDispose();
    }
    
}
