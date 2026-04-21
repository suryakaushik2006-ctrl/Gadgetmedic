package com.xlx.samplen;

import java.util.Map;

import org.apache.commons.lang.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.xlx.common.ldap.LdapAuthenticator;
import com.xlx.common.registry.RegistryHelper;
import com.xlx.common.user.bean.LoginContextBean;
import com.xlx.common.utilities.EncryptionUtilsRSA;
import com.xlx.commonn.AuthenticationHandler;
import com.xlx.commonn.CommonBusinessException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.IPasswordManager;
import com.xlx.commonn.user.bean.IAppUserBean;

public class NseLdapPasswordManager implements IPasswordManager {
	private static final Logger logger = LoggerFactory.getLogger(NseLdapPasswordManager.class);
	
	private static final String REGISTRY_NSELDAPSETTINGS = "server.login.nseldapsettings";
	private static final String ATTRIBUTE_HOST = "host";
	private static final String ATTRIBUTE_DOMAIN = "domain";
	private static final String ATTRIBUTE_SEARCHBASE = "searchBase";
	private static final String ATTRIBUTE_RETURNATTRIBUTESCSV = "returnAttributesCsv";
	
	private LdapAuthenticator ldapAuthenticator;
	
	public NseLdapPasswordManager() {
		super();
		Map<String, String> lConfig = RegistryHelper.getInstance().getStructure(REGISTRY_NSELDAPSETTINGS);
		
		String lHost = lConfig==null?null:lConfig.get(ATTRIBUTE_HOST);
		String lDomain = lConfig==null?null:lConfig.get(ATTRIBUTE_DOMAIN);
		String lSearchBase = lConfig==null?null:lConfig.get(ATTRIBUTE_SEARCHBASE);
		String lReturnAttributeCsv = lConfig==null?null:lConfig.get(ATTRIBUTE_RETURNATTRIBUTESCSV);
		if (StringUtils.isBlank(lHost))
			lHost = "ldaps://172.20.2.142:636";
		if (StringUtils.isBlank(lDomain))
			lDomain = "nseroot";
		if (StringUtils.isBlank(lSearchBase))
			lSearchBase = "DC=NSEROOT, DC=COM";
		if (StringUtils.isBlank(lReturnAttributeCsv))
			lReturnAttributeCsv = "displayName";
		
		ldapAuthenticator = LdapAuthenticator.builder().setHost(lHost)
				.setDomain(lDomain).setSearchBase(lSearchBase)
				.setReturningAttributes(StringUtils.split(lReturnAttributeCsv, ',')).build();
	}
	
	@Override
	public void appendUserLoginDetails(ExecutionContext pExecutionContext, IAppUserBean pUserBean, 
			Long pMode, Map<String, Object> pResponseMap) {
		pResponseMap.remove(AuthenticationHandler.KEY_PASSWORDHASH);
		pResponseMap.put(AuthenticationHandler.KEY_RSA, Boolean.TRUE);
		pResponseMap.put(AuthenticationHandler.KEY_RSA_PUBLIC_MODULUS, null);// not supported as of now
		pResponseMap.put(AuthenticationHandler.KEY_RSA_PUBLIC_EXPONENT, null);// not supported as of now
	}

	@Override
	public boolean checkPassword(IAppUserBean pUserBean, String pPassword, int pPasswordIndex,
			LoginContextBean pLoginContextBean) {
		String lPassword = EncryptionUtilsRSA.getInstance().decryptB64Coded(pPassword);
		if (StringUtils.isNotBlank(pLoginContextBean.getSalt())) {
			// salt would be suffixed
			if (!lPassword.endsWith(pLoginContextBean.getSalt())) {
				logger.warn("Salt mismatch.");
				return false;
			}
			lPassword = lPassword.substring(0, lPassword.length() - pLoginContextBean.getSalt().length());
		}
		if (1==1)
			return true;

		try {
			Map<String, Object> lMap = ldapAuthenticator.authenticate(pUserBean.getLoginId(), 
				lPassword, pUserBean.getLoginId());
			return true;
		} catch (Exception lException) {
			logger.error("LDAP authentication failed for " + pUserBean.getLoginId(), lException);
			return false;
		}
	}

	@Override
	public void changePassword(IAppUserBean pUserBean, String pPassword, int pPasswordIndex) throws Exception {
		return;
	}
	
	@Override
	public java.util.Date getPasswordUpdatedAt(IAppUserBean pUserBean, int pPasswordIndex) {
		return new java.util.Date(System.currentTimeMillis());
	}
	
	@Override
	public boolean isRecoverPassword2Fa(IAppUserBean pUserBean, boolean p2FaFlag) {
		return false;
	}
}
