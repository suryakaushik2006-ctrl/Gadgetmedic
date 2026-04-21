package com.xlx.samplen;

import java.sql.Connection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletContext;
import javax.ws.rs.core.Context;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.xlx.common.memdb.MemoryDBConnection;
import com.xlx.common.memdb.MemoryDBManager;
import com.xlx.common.memdb.MemoryTable;
import com.xlx.common.utilities.DBHelper;
import com.xlx.common.utilities.EncryptionUtilsRSA;
import com.xlx.commonn.AbstractJerseyInitializer;
import com.xlx.commonn.BeanMetaFactory;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.GenericDAO;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.bean.LoginSessionBean;
import com.xlx.commonn.user.bean.IAppUserBean;
import com.xlx.samplen.user.bean.AppUserBean;

public class AppInitializer extends AbstractJerseyInitializer {

	private static final Logger logger = LoggerFactory.getLogger(AppInitializer.class);

	public AppInitializer(@Context ServletContext pServletContext) {
		super(pServletContext);
	}

	@Override
	protected String[] getResourcePackages() {
		return new String[] { "com.xlx.commonn.rest", "com.xlx.samplen.user.rest", "com.xlx.samplen.test.rest", "com.xlx.commonn.report.rest", "com.xlx.samplen.ajaytest.rest"};
	}

	@Override
	protected Map<String, Object> getFactoryConfig() {
		EncryptionUtilsRSA.getInstance(null, null);
		Map<String, Object> lConfig = new HashMap<String, Object>();
		lConfig.put(BeanMetaFactory.KEY_DATE_FORMAT, "dd-MMM-yyyy");
		lConfig.put(BeanMetaFactory.KEY_DECIMAL_FORMAT, "##,##,##,##,##,##,##,###.00");
		return lConfig;
	}

	@Override
	public void loadTable(String pTableName, boolean pForce) throws Exception {
		try (Connection lConnection = DBHelper.getInstance().getConnection();) {
			MemoryDBManager lMemoryDBManager = MemoryDBManager.getInstance();
			if ((pTableName == null) || IAppUserBean.ENTITY_NAME.equals(pTableName)) {
				MemoryTable lMemoryTable = new MemoryTable(IAppUserBean.ENTITY_NAME, AppUserBean.class);
				if (pForce || !lMemoryDBManager.tableExists(lMemoryTable)) {
					lMemoryTable.addIndex(IAppUserBean.f_Domain_LoginId, true,
							new int[] { AppUserBean.idx_Domain, AppUserBean.idx_LoginId });
					lMemoryTable.addIndex(IAppUserBean.f_Id, true, new int[] { AppUserBean.idx_Id });
					String lSql = "SELECT * FROM AppUsers WHERE AURecordVersion > 0";
					GenericDAO<AppUserBean> lAppUserDAO = new GenericDAO<AppUserBean>(AppUserBean.class);
					List<AppUserBean> lList = lAppUserDAO.findListFromSql(lConnection, lSql, -1);
					lMemoryTable.addRows(lList);
					lMemoryDBManager.addDistributedTable(lMemoryTable, true);
				}
			}
		}
	}

	@Override
	public void addUserBean(ExecutionContext pExecutionContext, IAppUserBean pUserBean) throws Exception {
		Connection lConnection = pExecutionContext.getConnection();
		MemoryDBConnection lMemoryDBConnection = pExecutionContext.getMemoryDBConnection();
		GenericDAO<AppUserBean> lAppUserDAO = new GenericDAO<AppUserBean>(AppUserBean.class);
		lAppUserDAO.insertUsingPrepared(lConnection, (AppUserBean) pUserBean);
		lMemoryDBConnection.addRow(IAppUserBean.ENTITY_NAME, pUserBean);
	}

	@Override
	public void updateUserBean(ExecutionContext pExecutionContext, IAppUserBean pUserBean, String pFieldGroup)
			throws Exception {
		Connection lConnection = pExecutionContext.getConnection();
		MemoryDBConnection lMemoryDBConnection = pExecutionContext.getMemoryDBConnection();
		GenericDAO<AppUserBean> lAppUserDAO = new GenericDAO<AppUserBean>(AppUserBean.class);
		lAppUserDAO.updateUsingPrepared(lConnection, (AppUserBean) pUserBean,
				pFieldGroup == null ? BeanMeta.FIELDGROUP_UPDATE : pFieldGroup);
		lMemoryDBConnection.deleteRow(IAppUserBean.ENTITY_NAME, IAppUserBean.f_Id, pUserBean);
		lMemoryDBConnection.addRow(IAppUserBean.ENTITY_NAME, pUserBean);
	}

	@Override
	public void appendUserInfo(ExecutionContext pExecutionContext, IAppUserBean pAppUserBean,
			LoginSessionBean pLoginSessionBean, Map<String, Object> pUserInfo) {
		AppUserBean lAppUserBean = (AppUserBean) pAppUserBean;
		pUserInfo.put("entityName", "");
		try {
			if (AppConstants.DOMAIN_PLATFORM.equals(lAppUserBean.getDomain())) {
				pUserInfo.put("entityName", "Exchange");
			} else {
				pUserInfo.put("entityName", "XXXX");
			}
			pUserInfo.put("userTypes", lAppUserBean.getUserTypes());
		} catch (Exception lException) {
			logger.error("Error while getting app entiy bean for " + pAppUserBean.getDomain(), lException);
		}
	}

	@Override
	public String[][] getUserTypes(ExecutionContext pExecutionContext) throws Exception {
		return null;
	}

	@Override
	public boolean isPlatformAdmin(IAppUserBean pAppUserBean) {
		return AppConstants.DOMAIN_PLATFORM.equals(pAppUserBean.getDomain());
	}

}
