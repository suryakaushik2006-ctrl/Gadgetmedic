
package com.xlx.samplen.test.bo;

import java.util.List;

import org.apache.commons.lang.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.xlx.commonn.BeanMetaFactory;
import com.xlx.commonn.CommonValidationException;
import com.xlx.commonn.bean.BeanFieldMeta.ValidationFailBean;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.bean.FileUploadBean;
import com.xlx.commonn.bo.BaseFileUploader;
import com.xlx.commonn.bo.FileUploaderFactory;
import com.xlx.samplen.test.bean.EmployeeBean;

public class EmployeeUploader extends BaseFileUploader {
    private static final Logger logger = LoggerFactory.getLogger(EmployeeUploader.class);
    public static final String SEPERATOR = ",";
    public static final String FILE_TYPE = "employee";
    private EmployeeBO employeeBO;
    private BeanMeta employeeBeanMeta;
    
    public EmployeeUploader() {
        super();
        employeeBO = new EmployeeBO();
        employeeBeanMeta = BeanMetaFactory.getInstance().getBeanMeta(EmployeeBean.class);
    }

    @Override
    public TransactionMode getTransactionMode() {
        return TransactionMode.File;
    }
    
    @Override
    public boolean buildReturnFile() {
        return true;
    }

    @Override
    public boolean onData(int pIndex, String pRecord, FileUploadBean pFileUploadBean) {
        StringBuilder lResponseBuffer = pFileUploadBean.getResponseBuffer();
        lResponseBuffer.append(pRecord).append(SEPERATOR);
        try {
            String[] lValues = StringUtils.split(pRecord, SEPERATOR);
            EmployeeBean lEmployeeBean = new EmployeeBean();
            List<ValidationFailBean> lValidationExceptions = employeeBeanMeta.validateAndParse(lEmployeeBean, lValues, BeanMeta.FIELDGROUP_UPLOAD, null, null);
            if ((lValidationExceptions == null) || (lValidationExceptions.size() > 0))
                throw new CommonValidationException(lValidationExceptions);
            employeeBO.save(pFileUploadBean.getExecutionContext(), lEmployeeBean, pFileUploadBean.getAppUserBean(), true);
            lResponseBuffer.append("SUCCESS").append(FileUploaderFactory.RECORD_SEPARATOR);
            return true;
        } catch (Exception lException) {
            logger.error("Error while processing record " + pRecord, lException);
            lResponseBuffer.append(lException.getMessage()).append(FileUploaderFactory.RECORD_SEPARATOR);
            return false;
        }
    }
}
