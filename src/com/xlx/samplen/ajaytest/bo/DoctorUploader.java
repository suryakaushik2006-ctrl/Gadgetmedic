
package com.xlx.samplen.ajaytest.bo;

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
import com.xlx.samplen.ajaytest.bean.DoctorBean;

public class DoctorUploader extends BaseFileUploader {
    private static final Logger logger = LoggerFactory.getLogger(DoctorUploader.class);
    public static final String SEPERATOR = ",";
    public static final String FILE_TYPE = "doctor";
    private DoctorBO doctorBO;
    private BeanMeta doctorBeanMeta;
    
    public DoctorUploader() {
        super();
        doctorBO = new DoctorBO();
        doctorBeanMeta = BeanMetaFactory.getInstance().getBeanMeta(DoctorBean.class);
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
            DoctorBean lDoctorBean = new DoctorBean();
            List<ValidationFailBean> lValidationExceptions = doctorBeanMeta.validateAndParse(lDoctorBean, lValues, BeanMeta.FIELDGROUP_UPLOAD, null, null);
            if ((lValidationExceptions == null) || (lValidationExceptions.size() > 0))
                throw new CommonValidationException(lValidationExceptions);
            doctorBO.save(pFileUploadBean.getExecutionContext(), lDoctorBean, pFileUploadBean.getAppUserBean(), true);
            lResponseBuffer.append("SUCCESS").append(FileUploaderFactory.RECORD_SEPARATOR);
            return true;
        } catch (Exception lException) {
            logger.error("Error while processing record " + pRecord, lException);
            lResponseBuffer.append(lException.getMessage()).append(FileUploaderFactory.RECORD_SEPARATOR);
            return false;
        }
    }
}
