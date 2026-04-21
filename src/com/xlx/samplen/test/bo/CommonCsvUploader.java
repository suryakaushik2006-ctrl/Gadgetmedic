package com.xlx.samplen.test.bo;

import java.sql.Connection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.commons.lang.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.xlx.commonn.BeanMetaFactory;
import com.xlx.commonn.CommonValidationException;
import com.xlx.commonn.GenericBean;
import com.xlx.commonn.GenericDAO;
import com.xlx.commonn.bean.BeanFieldMeta.ValidationFailBean;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.bean.FileUploadBean;
import com.xlx.commonn.bo.BaseFileUploader;

public class CommonCsvUploader extends BaseFileUploader {
    private static final Logger logger = LoggerFactory.getLogger(LocationUploader.class);
    public static final String SEPERATOR = ",";
    public static final String FILE_TYPE = "commoncsv";
    private BeanMeta beanMeta;
    private GenericDAO<GenericBean> genericDAO;
    
    public CommonCsvUploader() {
        super();
    }

    @Override
    public TransactionMode getTransactionMode() {
        return TransactionMode.File;
    }
    
    @Override
    public void onStart(FileUploadBean pFileUploadBean) throws Exception {
    	beanMeta = BeanMetaFactory.getInstance().getBeanMeta(null, "com\\xlx\\samplen\\test\\bean\\CountryMasterBean.json");
    	genericDAO = new GenericDAO<GenericBean>(GenericBean.class, null, beanMeta);
    }

    @Override
    public boolean onData(int pIndex, String pRecord, FileUploadBean pFileUploadBean) {
        try {
            String[] lValues = StringUtils.split(pRecord, SEPERATOR);
            GenericBean lGenericBean = new GenericBean();
            List<ValidationFailBean> lValidationExceptions = beanMeta.validateAndParse(lGenericBean, lValues, BeanMeta.FIELDGROUP_UPLOAD, null, null);
            if ((lValidationExceptions == null) || (lValidationExceptions.size() > 0))
                throw new CommonValidationException(lValidationExceptions);
            
            Connection lConnection = pFileUploadBean.getExecutionContext().getConnection();
            GenericBean lDbBean = genericDAO.findByPrimaryKeyUsingPrepared(lConnection, lGenericBean);
            if (lDbBean == null) {
            	if (beanMeta.getCreatorField() != null)
            		lGenericBean.setProperty(beanMeta.getCreatorField().getName(), pFileUploadBean.getAppUserBean().getId());
            	genericDAO.insertUsingPrepared(pFileUploadBean.getExecutionContext().getConnection(), lGenericBean, BeanMeta.FIELDGROUP_INSERT);
            } else {
            	if (beanMeta.getUpdatorField() != null)
            		lGenericBean.setProperty(beanMeta.getUpdatorField().getName(), pFileUploadBean.getAppUserBean().getId());
            	if (beanMeta.getRecordVersionField() != null)
            		lGenericBean.setProperty(beanMeta.getRecordVersionField().getName(), 
            				lDbBean.getProperty(beanMeta.getRecordVersionField().getName()));
            	genericDAO.updateUsingPrepared(pFileUploadBean.getExecutionContext().getConnection(), lGenericBean, BeanMeta.FIELDGROUP_UPDATE);
            }
            return true;
        } catch (Exception lException) {
            logger.error("Error while processing record " + pRecord, lException);
            return false;
        }
    }
}
