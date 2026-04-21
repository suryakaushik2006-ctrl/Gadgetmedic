<%@page import="com.xlx.commonn.IKeyValEnumInterface,java.util.TreeMap,java.util.Map,java.util.HashMap,java.util.ArrayList,com.xlx.commonn.bean.BeanFieldMeta.DataType, com.xlx.commonn.bean.BeanFieldMeta, com.xlx.commonn.bean.BeanMeta,com.xlx.commonn.bean.BeanFieldMeta.DataSetType"%><%@include file="common.jsp"%><%!%><%String lConfig = request.getParameter("config");
BeanMeta lBeanMeta = getBeanMeta(application,lConfig);
String[] lPackageClass = getPackageClassName(lConfig);
String lPackage = lPackageClass[0];
String lClassName = lPackageClass[1];
String lLowerClassName = initLower(lClassName);
ArrayList<ObjectFieldDetailBean> lAllOtherBeanFields = new ArrayList<ObjectFieldDetailBean>();
for (BeanFieldMeta lBeanFieldMeta : lBeanMeta.getDatabaseFieldList()) {
    if (lBeanFieldMeta.getDataType() != DataType.OBJECT) continue;
    if (lBeanFieldMeta.isNonJson()) continue;
    ObjectFieldDetailBean lObjectFieldDetailBean = new ObjectFieldDetailBean(application, lBeanMeta, lBeanFieldMeta);
    lAllOtherBeanFields.add(lObjectFieldDetailBean);
}%>package <%=lPackage%>.bo;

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
import <%=lPackage %>.bean.<%=lClassName%>Bean;

public class <%=lClassName%>Uploader extends BaseFileUploader {
    private static final Logger logger = LoggerFactory.getLogger(<%=lClassName%>Uploader.class);
    public static final String SEPERATOR = ",";
    public static final String FILE_TYPE = "<%=lLowerClassName%>";
    private <%=lClassName%>BO <%=lLowerClassName%>BO;
    private BeanMeta <%=lLowerClassName%>BeanMeta;
    
    public <%=lClassName%>Uploader() {
        super();
        <%=lLowerClassName%>BO = new <%=lClassName%>BO();
        <%=lLowerClassName%>BeanMeta = BeanMetaFactory.getInstance().getBeanMeta(<%=lClassName%>Bean.class);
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
            <%=lClassName%>Bean l<%=lClassName%>Bean = new <%=lClassName%>Bean();
            List<ValidationFailBean> lValidationExceptions = <%=lLowerClassName%>BeanMeta.validateAndParse(l<%=lClassName%>Bean, lValues, BeanMeta.FIELDGROUP_UPLOAD, null, null);
            if ((lValidationExceptions == null) || (lValidationExceptions.size() > 0))
                throw new CommonValidationException(lValidationExceptions);
            <%=lLowerClassName%>BO.save(pFileUploadBean.getExecutionContext(), l<%=lClassName%>Bean, pFileUploadBean.getAppUserBean(), true);
            lResponseBuffer.append("SUCCESS").append(FileUploaderFactory.RECORD_SEPARATOR);
            return true;
        } catch (Exception lException) {
            logger.error("Error while processing record " + pRecord, lException);
            lResponseBuffer.append(lException.getMessage()).append(FileUploaderFactory.RECORD_SEPARATOR);
            return false;
        }
    }
}
