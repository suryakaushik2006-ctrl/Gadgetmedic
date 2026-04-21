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
import com.xlx.samplen.test.bean.LocationBean;

public class LocationUploader extends BaseFileUploader {
    private static final Logger logger = LoggerFactory.getLogger(LocationUploader.class);
    public static final String SEPERATOR = ",";
    public static final String FILE_TYPE = "location";
    private LocationBO locationBO;
    private BeanMeta locationBeanMeta;
    
    public LocationUploader() {
        super();
        locationBO = new LocationBO();
        locationBeanMeta = BeanMetaFactory.getInstance().getBeanMeta(LocationBean.class);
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
    public void onStart(FileUploadBean pFileUploadBean) throws Exception {
    	byte[] lTriggerFileContents = pFileUploadBean.getTriggerFileContents();
    	if (lTriggerFileContents != null) {
    		String lFileContents = pFileUploadBean.getFileContents();
    		// TODO : check triggerfile contents wrt filecontents.
    	}
    }

    @Override
    public boolean onData(int pIndex, String pRecord, FileUploadBean pFileUploadBean) {
        StringBuilder lResponseBuffer = pFileUploadBean.getResponseBuffer();
        lResponseBuffer.append(pRecord).append(SEPERATOR);
        try {
            String[] lValues = StringUtils.split(pRecord, SEPERATOR);
            LocationBean lLocationBean = new LocationBean();
            List<ValidationFailBean> lValidationExceptions = locationBeanMeta.validateAndParse(lLocationBean, lValues, BeanMeta.FIELDGROUP_UPLOAD, null, null);
            if ((lValidationExceptions == null) || (lValidationExceptions.size() > 0))
                throw new CommonValidationException(lValidationExceptions);
            locationBO.save(pFileUploadBean.getExecutionContext(), lLocationBean, null, pFileUploadBean.getAppUserBean(), true);
            lResponseBuffer.append("SUCCESS").append(FileUploaderFactory.RECORD_SEPARATOR);
            return true;
        } catch (Exception lException) {
            logger.error("Error while processing record " + pRecord, lException);
            lResponseBuffer.append(lException.getMessage()).append(FileUploaderFactory.RECORD_SEPARATOR);
            return false;
        }
    }
    
    @Override
    public String getActualFileNameForTriggerFile(String pTriggerFileName) {
    	int lPos = pTriggerFileName.lastIndexOf(".trg");
    	return pTriggerFileName.substring(0, lPos);
    }
}
