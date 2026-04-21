package com.xlx.samplen.user.bean;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.commons.lang.StringUtils;

import com.xlx.common.memdb.MemoryDBManager;
import com.xlx.common.memdb.MemoryTable;
import com.xlx.common.user.bean.UserFormatsBean;
import com.xlx.common.utilities.CommonUtilities;
import com.xlx.commonn.BeanMetaFactory;
import com.xlx.commonn.CommonAppConstants;
import com.xlx.commonn.CommonAppConstants.YesNo;
import com.xlx.commonn.IKeyValEnumInterface;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.user.bean.IAppUserBean;
import com.xlx.samplen.AppConstants;
import com.xlx.samplen.NseLdapPasswordManager;

import groovy.json.JsonBuilder;
import groovy.json.JsonSlurper;

public class AppUserBean implements IAppUserBean {
	private static NseLdapPasswordManager DUMMYPASSWORDMANAGER = new NseLdapPasswordManager();
    public enum Type implements IKeyValEnumInterface<Long>{
        Admin(Long.valueOf(1),"Admin"),User(Long.valueOf(2),"User");
        
        private final Long code;
        private final String desc;
        private Type(Long pCode, String pDesc) {
            code = pCode;
            desc = pDesc;
        }
        public Long getCode() {
            return code;
        }
        public String toString() {
        	return desc;
        }
    }

    private Long id;
    private String domain;
    private String loginId;
    private String password1;
    private Timestamp passwordUpdatedAt1;
    private YesNo forcePasswordChange;
    private Status status;
    private String reason;
    private Long failedLoginCount;
    private Type type;
    private String salutation;
    private String firstName;
    private String middleName;
    private String lastName;
    private String telephone;
    private String mobile;
    private String email;
    private List<String> secretQuestions;
    private List<String> secretAnswers;
    private String secretText;
    private String secretImage;
    private String otpEmail;
	private String otpMobile;
	private String rsaTokenKey;
    private List<Long> rmIdList;
    private Long recordCreator;
    private Timestamp recordCreateTime;
    private Long recordUpdator;
    private Timestamp recordUpdateTime;
    private Long recordVersion;

    public Long getId() {
        return id;
    }

    public void setId(Long pId) {
        id = pId;
    }

    public String getDomain() {
        return domain;
    }

    public void setDomain(String pDomain) {
        domain = pDomain;
    }

    public String getLoginId() {
        return loginId;
    }

    public void setLoginId(String pLoginId) {
        loginId = pLoginId;
    }

    public String getPassword1() {
        return password1;
    }

    public void setPassword1(String pPassword1) {
        password1 = pPassword1;
    }

    public Timestamp getPasswordUpdatedAt1() {
        return passwordUpdatedAt1;
    }

    public void setPasswordUpdatedAt1(Timestamp pPasswordUpdatedAt1) {
        passwordUpdatedAt1 = pPasswordUpdatedAt1;
    }

    public YesNo getForcePasswordChange() {
        return forcePasswordChange;
    }

    public void setForcePasswordChange(YesNo pForcePasswordChange) {
        forcePasswordChange = pForcePasswordChange;
    }

    public Status getStatus() {
        return status;
    }

    public void setStatus(Status pStatus) {
        status = pStatus;
    }

    public String getReason() {
        return reason;
    }

    public void setReason(String pReason) {
        reason = pReason;
    }

    public Long getFailedLoginCount() {
        return failedLoginCount;
    }

    public void setFailedLoginCount(Long pFailedLoginCount) {
        failedLoginCount = pFailedLoginCount;
    }

    public Type getType() {
        return type;
    }

    public void setType(Type pType) {
        type = pType;
    }

    public String getSalutation() {
        return salutation;
    }

    public void setSalutation(String pSalutation) {
        salutation = pSalutation;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String pFirstName) {
        firstName = pFirstName;
    }

    public String getMiddleName() {
        return middleName;
    }

    public void setMiddleName(String pMiddleName) {
        middleName = pMiddleName;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String pLastName) {
        lastName = pLastName;
    }

    public String getTelephone() {
        return telephone;
    }

    public void setTelephone(String pTelephone) {
        telephone = pTelephone;
    }

    public String getMobile() {
        return mobile;
    }

    public void setMobile(String pMobile) {
        mobile = pMobile;
    }


    public String getEmail() {
        return email;
    }

    public void setEmail(String pEmail) {
        email = pEmail;
    }

    public String getSecuritySettings() {
        HashMap<String, Object> lSettings = new HashMap<String, Object>();
        if ((secretQuestions != null) && (secretQuestions.size() > 0))
            lSettings.put("q", secretQuestions);
        if ((secretAnswers != null) && (secretAnswers.size() > 0))
            lSettings.put("a", secretAnswers);
        if (StringUtils.isNotBlank(secretText))
            lSettings.put("txt", secretText);
        if (StringUtils.isNotBlank(secretImage))
            lSettings.put("img", secretImage);
        if (StringUtils.isNotBlank(otpEmail))
        	lSettings.put("oe", otpEmail);
        if (StringUtils.isNotBlank(otpMobile))
        	lSettings.put("om", otpMobile);
        if (StringUtils.isNotBlank(rsaTokenKey))
        	lSettings.put("rtk", rsaTokenKey);
        if (lSettings.isEmpty())
            return null;
        else
            return new JsonBuilder(lSettings).toString();
    }

    public void setSecuritySettings(String pSecuritySettings) {
        if (StringUtils.isNotBlank(pSecuritySettings)) {
            JsonSlurper lJsonSlurper = new JsonSlurper();
            Map<String, Object> lMap = (Map<String, Object>)lJsonSlurper.parseText(pSecuritySettings);
            secretQuestions = (List<String>)lMap.get("q");
            secretAnswers = (List<String>)lMap.get("a");
            secretText = (String)lMap.get("txt");
            secretImage = (String)lMap.get("img");
            otpEmail = (String)lMap.get("oe");
            otpMobile = (String)lMap.get("om");
            rsaTokenKey = (String)lMap.get("rtk");
            if ((secretQuestions == null) || (secretAnswers == null) || (secretQuestions.size() != secretAnswers.size()) || (secretQuestions.size() == 0)) {
                secretQuestions = null;
                secretAnswers = null;
            }
        }
    }

    public List<String> getSecretQuestions() {
        return secretQuestions;
    }

    public void setSecretQuestions(List<String> pSecretQuestions) {
        secretQuestions = pSecretQuestions;
    }

    public List<String> getSecretAnswers() {
        return secretAnswers;
    }

    public void setSecretAnswers(List<String> pSecretAnswers) {
        secretAnswers = pSecretAnswers;
    }

    public String getSecretText() {
        return secretText;
    }

    public void setSecretText(String pSecretText) {
        secretText = pSecretText;
    }

    public String getSecretImage() {
        return secretImage;
    }

    public void setSecretImage(String pSecretImage) {
        secretImage = pSecretImage;
    }

    public String getOtpEmail() {
		return otpEmail;
	}

	public void setOtpEmail(String pOtpEmail) {
		otpEmail = pOtpEmail;
	}

	public String getOtpMobile() {
		return otpMobile;
	}

	public void setOtpMobile(String pOtpMobile) {
		otpMobile = pOtpMobile;
	}

	public String getRsaTokenKey() {
		return rsaTokenKey;
	}

	public void setRsaTokenKey(String pRsaTokenKey) {
		rsaTokenKey = pRsaTokenKey;
	}

	public List<Long> getRmIdList() {
        return rmIdList;
    }

    public void setRmIdList(List<Long> pRmIdList) {
        rmIdList = pRmIdList;
    }

    public String getRmIds() {
        if (rmIdList == null) return null;
        else return new JsonBuilder(rmIdList).toString();
    }

    public void setRmIds(String pRmIds) {
        if (pRmIds == null) rmIdList = null;
        else {
            List<Integer> lRmIdList = (List<Integer>)(new JsonSlurper().parseText(pRmIds));
            rmIdList = new ArrayList<Long>();
            for (Integer lRmId : lRmIdList) {
                rmIdList.add(Long.valueOf(lRmId.longValue()));
            }
        }
    }
    
    public Long getRecordCreator() {
        return recordCreator;
    }

    public void setRecordCreator(Long pRecordCreator) {
        recordCreator = pRecordCreator;
    }

    public Timestamp getRecordCreateTime() {
        return recordCreateTime;
    }

    public void setRecordCreateTime(Timestamp pRecordCreateTime) {
        recordCreateTime = pRecordCreateTime;
    }

    public Long getRecordUpdator() {
        return recordUpdator;
    }

    public void setRecordUpdator(Long pRecordUpdator) {
        recordUpdator = pRecordUpdator;
    }

    public Timestamp getRecordUpdateTime() {
        return recordUpdateTime;
    }

    public void setRecordUpdateTime(Timestamp pRecordUpdateTime) {
        recordUpdateTime = pRecordUpdateTime;
    }

    public Long getRecordVersion() {
        return recordVersion;
    }

    public void setRecordVersion(Long pRecordVersion) {
        recordVersion = pRecordVersion;
    }

    public String getName() {
        StringBuilder lName = new StringBuilder();
        lName.append(salutation).append(" ").append(firstName);
        if (StringUtils.isNotBlank(middleName))
            lName.append(" ").append(middleName);
        if (StringUtils.isNotBlank(lastName))
            lName.append(" ").append(lastName);
        return lName.toString();
    }
    
    public void setName(String pName) {
        
    }
    
    public String getEntityName() {
        return ENTITY_NAME;
    }

    public void fill(String pMessage, UserFormatsBean pUserFormatsBean) {
        BeanMeta lBeanMeta = BeanMetaFactory.getInstance().getBeanMeta(AppUserBean.class);
        lBeanMeta.validateAndParse(this, pMessage, null, null);
    }

    public String getAsString(UserFormatsBean pUserFormatsBean) {
        BeanMeta lBeanMeta = BeanMetaFactory.getInstance().getBeanMeta(AppUserBean.class);
        return lBeanMeta.formatAsJson(this);
    }

    public Object getColumnValue(String pColumnName) {
        return null;
    }

    public Object getColumnValue(int pColumnIndex) {
        switch(pColumnIndex) {
            case idx_Id : return id;
            case idx_Domain : return domain;
            case idx_LoginId : return loginId;
        }
        return null;
    }
    private AppUserBean backupBean;
    public void backup() {
        if (backupBean == null)
            backupBean = new AppUserBean();
        backupBean.setId(getId());
        backupBean.setDomain(getDomain());
        backupBean.setLoginId(getLoginId());
        backupBean.setPassword1(getPassword1());
        backupBean.setPasswordUpdatedAt1(getPasswordUpdatedAt1());
        backupBean.setForcePasswordChange(getForcePasswordChange());
        backupBean.setStatus(getStatus());
        backupBean.setReason(getReason());
        backupBean.setFailedLoginCount(getFailedLoginCount());
        backupBean.setType(getType());
        backupBean.setSalutation(getSalutation());
        backupBean.setFirstName(getFirstName());
        backupBean.setMiddleName(getMiddleName());
        backupBean.setLastName(getLastName());
        backupBean.setTelephone(getTelephone());
        backupBean.setMobile(getMobile());
        backupBean.setEmail(getEmail());
        backupBean.setSecuritySettings(getSecuritySettings());
        backupBean.setSecretQuestions(getSecretQuestions());
        backupBean.setSecretAnswers(getSecretAnswers());
        backupBean.setSecretText(getSecretText());
        backupBean.setSecretImage(getSecretImage());
        backupBean.setOtpEmail(getOtpEmail());
        backupBean.setOtpMobile(getOtpMobile());
        backupBean.setRsaTokenKey(getRsaTokenKey());
        backupBean.setRecordCreator(getRecordCreator());
        backupBean.setRecordCreateTime(getRecordCreateTime());
        backupBean.setRecordUpdator(getRecordUpdator());
        backupBean.setRecordUpdateTime(getRecordUpdateTime());
        backupBean.setRecordVersion(getRecordVersion());

    }

    public void rollback() {
        if (backupBean != null) {
            setId(backupBean.getId());
            setDomain(backupBean.getDomain());
            setLoginId(backupBean.getLoginId());
            setPassword1(backupBean.getPassword1());
            setPasswordUpdatedAt1(backupBean.getPasswordUpdatedAt1());
            setForcePasswordChange(backupBean.getForcePasswordChange());
            setStatus(backupBean.getStatus());
            setReason(backupBean.getReason());
            setFailedLoginCount(backupBean.getFailedLoginCount());
            setType(backupBean.getType());
            setSalutation(backupBean.getSalutation());
            setFirstName(backupBean.getFirstName());
            setMiddleName(backupBean.getMiddleName());
            setLastName(backupBean.getLastName());
            setTelephone(backupBean.getTelephone());
            setMobile(backupBean.getMobile());
            setEmail(backupBean.getEmail());
            setSecuritySettings(backupBean.getSecuritySettings());
            setSecretQuestions(backupBean.getSecretQuestions());
            setSecretAnswers(backupBean.getSecretAnswers());
            setSecretText(backupBean.getSecretText());
            setSecretImage(backupBean.getSecretImage());
            setOtpEmail(backupBean.getOtpEmail());
            setOtpMobile(backupBean.getOtpMobile());
            setRsaTokenKey(backupBean.getRsaTokenKey());
            setRecordCreator(backupBean.getRecordCreator());
            setRecordCreateTime(backupBean.getRecordCreateTime());
            setRecordUpdator(backupBean.getRecordUpdator());
            setRecordUpdateTime(backupBean.getRecordUpdateTime());
            setRecordVersion(backupBean.getRecordVersion());
        }
    }

    public void commit() {
        if (backupBean != null) {
            backupBean.setId(null);
            backupBean.setDomain(null);
            backupBean.setLoginId(null);
            backupBean.setPassword1(null);
            backupBean.setPasswordUpdatedAt1(null);
            backupBean.setForcePasswordChange(null);
            backupBean.setStatus(null);
            backupBean.setReason(null);
            backupBean.setFailedLoginCount(null);
            backupBean.setType(null);
            backupBean.setSalutation(null);
            backupBean.setFirstName(null);
            backupBean.setMiddleName(null);
            backupBean.setLastName(null);
            backupBean.setTelephone(null);
            backupBean.setMobile(null);
            backupBean.setEmail(null);
            backupBean.setSecuritySettings(null);
            backupBean.setSecretQuestions(null);
            backupBean.setSecretAnswers(null);
            backupBean.setSecretText(null);
            backupBean.setSecretImage(null);
            backupBean.setOtpEmail(null);
            backupBean.setOtpMobile(null);
            backupBean.setRsaTokenKey(null);
            backupBean.setRecordCreator(null);
            backupBean.setRecordCreateTime(null);
            backupBean.setRecordUpdator(null);
            backupBean.setRecordUpdateTime(null);
            backupBean.setRecordVersion(null);
        }
    }

    public String getPassword2() {
        return null;
    }

    public void setPassword2(String pPassword) {
    }

    public Timestamp getPasswordUpdatedAt2() {
        return null;
    }

    public void setPasswordUpdatedAt2(Timestamp pTimestamp) {
    }

    public List<String> getUserTypes() {
        List<String> lUserTypes = new ArrayList<String>();
        try {
            String lEntityType;
            String lUserType = type.getCode().toString();
            if (AppConstants.DOMAIN_PLATFORM.equals(domain)) {
                lEntityType = "E";
            } else {
                lEntityType = "X";
            }
            lUserTypes.add(lEntityType + lUserType);
            lUserTypes.add(lEntityType);
            lUserTypes.add(lUserType);
        } catch (Exception lException) {
        }
        return lUserTypes;
    }

    public Object getPreference(PreferenceKey pPrefKey) {
    	if (pPrefKey == PreferenceKey.PasswordManager)
    		return DUMMYPASSWORDMANAGER;
        return null;
    }

}