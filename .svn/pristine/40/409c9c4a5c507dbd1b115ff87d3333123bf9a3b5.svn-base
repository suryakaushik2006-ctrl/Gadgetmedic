package com.xlx.commonn;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.xlx.common.utilities.DBHelper;
import com.xlx.common.utilities.FormatHelper;
import com.xlx.commonn.GenericDAO.AuditAction;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.samplen.test.bean.TestDao1Bean;

public class GenericDAOTest1 implements ResultSetListener<TestDao1Bean> {
	private Logger logger = LoggerFactory.getLogger(GenericDAOTest1.class);
	
	private GenericDAO<TestDao1Bean> testDao1;
	
	public GenericDAOTest1() {
		super();
		testDao1 = new GenericDAO<TestDao1Bean>(TestDao1Bean.class);
	}
	
	private TestDao1Bean getTestDao1Bean(int pSuffix, boolean pUpdate) {
		TestDao1Bean lTestDao1Bean = new TestDao1Bean();
		lTestDao1Bean.setPk1("A" + pSuffix);
		lTestDao1Bean.setPk2("B" + pSuffix);
		boolean lFlag = pSuffix%2>0;
		if (pUpdate)
			lFlag = !lFlag;
		lTestDao1Bean.setStrColumn((pUpdate?"Upd_":"")+"StrColumn " + pSuffix);
		lTestDao1Bean.setStrColumnOpt(lFlag?lTestDao1Bean.getStrColumn():null);
		lTestDao1Bean.setIntColumn(Long.valueOf((pUpdate?20000:10000) + pSuffix));
		lTestDao1Bean.setIntColumnOpt(lFlag?lTestDao1Bean.getIntColumn():null);
		lTestDao1Bean.setDecColumn(new BigDecimal((pUpdate?20000:10000) + pSuffix));
		lTestDao1Bean.setDecColumnOpt(lFlag?lTestDao1Bean.getDecColumn():null);
		long lCurrentTime = 1581145414894l;
		lTestDao1Bean.setDateColumn(new java.sql.Date(lCurrentTime + (pUpdate?86400000:0)));
		lTestDao1Bean.setDateColumnOpt(lFlag?lTestDao1Bean.getDateColumn():null);
		lTestDao1Bean.setTimeColumn(new java.sql.Time(lCurrentTime + (pUpdate?86400000:0)));
		lTestDao1Bean.setTimeColumnOpt(lFlag?lTestDao1Bean.getTimeColumn():null);
		lTestDao1Bean.setDateTimeColumn(new java.sql.Timestamp(lCurrentTime + (pUpdate?86400000:0)));
		lTestDao1Bean.setDateTimeColumnOpt(lFlag?lTestDao1Bean.getDateTimeColumn():null);
		if (pUpdate) {
			lTestDao1Bean.setRecordCreator(Long.valueOf(1));// for audit
			lTestDao1Bean.setRecordCreateTime(new java.sql.Timestamp(lCurrentTime));// for audit
			lTestDao1Bean.setRecordUpdator(Long.valueOf(1));
			lTestDao1Bean.setRecordVersion(Long.valueOf(1));
		} else {
			lTestDao1Bean.setRecordCreator(Long.valueOf(1));
		}
		return lTestDao1Bean;
	}
	public void testInsert(Connection pConnection, int pSuffix) throws Exception {
		logger.info("Inserting " + pSuffix);
		TestDao1Bean lTestDao1Bean = getTestDao1Bean(pSuffix, false);
		testDao1.insertUsingPrepared(pConnection, lTestDao1Bean);
//		testDao1.insertUsingPrepared(pConnection, lTestDao1Bean, "insert1");
//		testDao1.insertUsingPrepared(pConnection, lTestDao1Bean, "insert2");
//		testDao1.insertUsingPrepared(pConnection, lTestDao1Bean, Arrays.asList(new String[] {"pk1","pk2","strColumn","intColumn","decColumn","dateColumn","timeColumn","dateTimeColumn","strColumnOpt","intColumnOpt","decColumnOpt","dateColumnOpt","timeColumnOpt","dateTimeColumnOpt","recordCreator","recordCreateTime","recordVersion"}));
//		testDao1.insertUsingPrepared(pConnection, lTestDao1Bean, Arrays.asList(new String[] {"pk1","pk2","strColumn","intColumn","decColumn","dateColumn","timeColumn","dateTimeColumn","recordCreator","recordCreateTime","recordVersion"}));
		testDao1.insertAuditUsingPrepared(pConnection, lTestDao1Bean, AuditAction.Insert, lTestDao1Bean.getRecordCreator());
		logger.info("Insert complete " + pSuffix);
	}
	public void testUpdate(Connection pConnection, int pSuffix) throws Exception {
		logger.info("Updating " + pSuffix);
		TestDao1Bean lTestDao1Bean = getTestDao1Bean(pSuffix, true);
		testDao1.updateUsingPrepared(pConnection, lTestDao1Bean, BeanMeta.FIELDGROUP_UPDATE);
//		testDao1.updateUsingPrepared(pConnection, lTestDao1Bean, "update1");
//		testDao1.updateUsingPrepared(pConnection, lTestDao1Bean, "update2");
//		testDao1.updateUsingPrepared(pConnection, lTestDao1Bean, Arrays.asList(new String[] {"pk1","pk2","strColumn","intColumn","decColumn","dateColumn","timeColumn","dateTimeColumn","strColumnOpt","intColumnOpt","decColumnOpt","dateColumnOpt","timeColumnOpt","dateTimeColumnOpt","recordUpdator","recordUpdateTime","recordVersion"}));
//		testDao1.updateUsingPrepared(pConnection, lTestDao1Bean, Arrays.asList(new String[] {"pk1","pk2","strColumn","intColumn","decColumn","dateColumn","timeColumn","dateTimeColumn","recordUpdator","recordUpdateTime","recordVersion"}));
		testDao1.insertAuditUsingPrepared(pConnection, lTestDao1Bean, AuditAction.Update, lTestDao1Bean.getRecordUpdator());
		logger.info("Update complete " + pSuffix);
	}
	public void testDelete(Connection pConnection, int pSuffix) throws Exception {
		logger.info("Deleting " + pSuffix);
		TestDao1Bean lTestDao1Bean = getTestDao1Bean(pSuffix, true);
		lTestDao1Bean.setRecordVersion(new Long(2));
		testDao1.deleteUsingPrepared(pConnection, lTestDao1Bean);
		testDao1.insertAuditUsingPrepared(pConnection, lTestDao1Bean, AuditAction.Delete, lTestDao1Bean.getRecordUpdator());
		logger.info("Delete complete " + pSuffix);
	}
	public void testFindByPrimaryKey(Connection pConnection, int pSuffix) throws Exception {
		logger.info("Finding by primary key " + pSuffix);
		TestDao1Bean lTestDao1Bean = new TestDao1Bean();
		lTestDao1Bean.setPk1("A" + pSuffix);
		lTestDao1Bean.setPk2("B" + pSuffix);
		lTestDao1Bean.setRecordVersion(Long.valueOf(2));
		lTestDao1Bean = testDao1.findByPrimaryKeyUsingPrepared(pConnection, lTestDao1Bean);
		printBean(lTestDao1Bean);
		logger.info("Find by primary key complete " + pSuffix);
	}
	public void testFindBean(Connection pConnection) throws Exception {
		logger.info("Finding Bean ");
		TestDao1Bean lFilterBean = new TestDao1Bean();
		
		lFilterBean.setPk1("A2");
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));
		lFilterBean.setPk2("B2");
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));
		logger.info("Find Bean complete ");
		
		lFilterBean.setStrColumn("Upd_StrColumn 2");
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));
		lFilterBean.setStrColumnOpt("Upd_StrColumn 2");
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));
		
		lFilterBean.setIntColumn(new Long(20002));
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));
		lFilterBean.setIntColumnOpt(new Long(20002));
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));
		
		lFilterBean.setDecColumn(new BigDecimal(20002));
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));
		lFilterBean.setDecColumnOpt(new BigDecimal(20002));
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));
		
		java.sql.Date lDate = new java.sql.Date(new SimpleDateFormat("dd-MMM-yyyy").parse("09-Feb-2020").getTime());
		lFilterBean.setDateColumn(lDate);
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));
		lFilterBean.setDateColumnOpt(lDate);
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));
		
		java.sql.Time lTime = new java.sql.Time(new SimpleDateFormat("HH:mm:ss").parse("12:33:35").getTime());
		lFilterBean.setTimeColumn(lTime);
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));
		lFilterBean.setTimeColumnOpt(lTime);
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));

		java.sql.Timestamp lTimestamp = new java.sql.Timestamp(new SimpleDateFormat("dd-MMM-yyyy HH:mm:ss.SSS").parse("09-Feb-2020 12:33:34.894").getTime());
		lFilterBean.setDateTimeColumn(lTimestamp);
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));
		lFilterBean.setDateTimeColumnOpt(lTimestamp);
		printBean(testDao1.findBeanUsingPrepared(pConnection, lFilterBean));
		
		//printBean(testDao1.findBean(pConnection, getSql()));
		List<Object> lParamValues = new ArrayList<Object>();
		printBean(testDao1.findBeanUsingPrepared(pConnection, getSql(lParamValues), lParamValues));
	}
	public void testFindList(Connection pConnection) throws Exception {
		logger.info("Finding Bean ");
		TestDao1Bean lFilterBean = new TestDao1Bean();
		
		java.sql.Date lDate = new java.sql.Date(new SimpleDateFormat("dd-MMM-yyyy").parse("09-Feb-2020").getTime());
		lFilterBean.setDateColumn(lDate);
		
		//printBeanList(testDao1.findListUsingPrepared(pConnection, lFilterBean));
		//printBeanList(testDao1.findListUsingPrepared(pConnection, lFilterBean, "TD1StrColumn"));
		//printBeanList(testDao1.findListUsingPrepared(pConnection, lFilterBean, Arrays.asList(new String[]{"strColumn"})));
		//printBeanList(testDao1.findListUsingPrepared(pConnection, lFilterBean, "TD1StrColumn", 1));
		//printBeanList(testDao1.findListUsingPrepared(pConnection, lFilterBean, Arrays.asList(new String[]{"strColumn"}), 1));
		//printBeanList(testDao1.findListFromSqlUsingPrepared(pConnection, getSql(), 0));
		//testDao1.findListFromSql(pConnection, getSql(), 0, this);
		String lSql = "SELECT * FROM TestDao1 WHERE  TD1DateColumn = ?  AND TD1RecordVersion > 0";
		List<Object> lParamValues = new ArrayList<Object>();
		lParamValues.add(lDate);
		//printBeanList(testDao1.findListFromSqlUsingPrepared(pConnection, lSql, lParamValues, 0));
		testDao1.findListFromSqlUsingPrepared(pConnection, lSql, lParamValues, 0, this);
	}
	private String getSql() {
		StringBuilder lSql = new StringBuilder();
		lSql.append("SELECT * FROM TestDao1 WHERE TD1RecordVersion > 0");
		lSql.append(" AND TD1Pk1 = 'A2' ");
		lSql.append(" AND TD1Pk2 = 'B2' ");
		lSql.append(" AND TD1StrColumn = 'Upd_StrColumn 2'  ");
		lSql.append(" AND TD1StrColumnOpt = 'Upd_StrColumn 2'  ");
		lSql.append(" AND TD1IntColumn = 20002  ");
		lSql.append(" AND TD1IntColumnOpt = 20002  ");
		lSql.append(" AND TD1DecColumn = 20002  ");
		lSql.append(" AND TD1DecColumnOpt = 20002  ");
		lSql.append(" AND TD1DateColumn = CONVERT(datetime,'09 Feb 2020')  ");
		lSql.append(" AND TD1DateColumnOpt = CONVERT(datetime,'09 Feb 2020')  ");
		lSql.append(" AND TD1TimeColumn = CONVERT(time,'12:33:35.000')  ");
		lSql.append(" AND TD1TimeColumnOpt = CONVERT(time,'12:33:35.000')  ");
		lSql.append(" AND TD1DateTimeColumn = CONVERT(datetime,'09 Feb 2020 12:33:34.894')  ");
		lSql.append(" AND TD1DateTimeColumnOpt = CONVERT(datetime,'09 Feb 2020 12:33:34.894')  ");
		return lSql.toString();
	}
	private String getSql(List<Object> pParamValues) {
		TestDao1Bean lTestDao1Bean = getTestDao1Bean(2, true);
		StringBuilder lSql = new StringBuilder();
		lSql.append("SELECT * FROM TestDao1 WHERE TD1RecordVersion > 0");
		lSql.append(" AND TD1Pk1 = ? "); pParamValues.add(lTestDao1Bean.getPk1());
		lSql.append(" AND TD1Pk2 = ? "); pParamValues.add(lTestDao1Bean.getPk2());
		lSql.append(" AND TD1StrColumn = ? "); pParamValues.add(lTestDao1Bean.getStrColumn());
		lSql.append(" AND TD1StrColumnOpt = ? "); pParamValues.add(lTestDao1Bean.getStrColumnOpt());
		lSql.append(" AND TD1IntColumn = ?  "); pParamValues.add(lTestDao1Bean.getIntColumn());
		lSql.append(" AND TD1IntColumnOpt = ? "); pParamValues.add(lTestDao1Bean.getIntColumnOpt());
		lSql.append(" AND TD1DecColumn = ?  "); pParamValues.add(lTestDao1Bean.getDecColumn());
		lSql.append(" AND TD1DecColumnOpt = ?"); pParamValues.add(lTestDao1Bean.getDecColumnOpt());
		lSql.append(" AND TD1DateColumn = ?  "); pParamValues.add(lTestDao1Bean.getDateColumn());
		lSql.append(" AND TD1DateColumnOpt = ?  "); pParamValues.add(lTestDao1Bean.getDateColumnOpt());
		//lSql.append(" AND TD1TimeColumn = ? "); pParamValues.add(lTestDao1Bean.getTimeColumn());
		//lSql.append(" AND TD1TimeColumnOpt = ? "); pParamValues.add(lTestDao1Bean.getTimeColumnOpt());
		lSql.append(" AND TD1DateTimeColumn = ? "); pParamValues.add(lTestDao1Bean.getDateTimeColumn());
		lSql.append(" AND TD1DateTimeColumnOpt = ? "); pParamValues.add(lTestDao1Bean.getDateTimeColumnOpt());
		return lSql.toString();
	}
	private void printBean(TestDao1Bean pTestDao1Bean) {
		logger.info("#######");
		logger.info(pTestDao1Bean==null?"NO DATA FOUND":testDao1.getBeanMeta().formatAsJson(pTestDao1Bean));
		logger.info("#######");
	}
	private void printBeanList(List<TestDao1Bean> pBeanList) {
		logger.info("####### " + pBeanList.size());
		for (TestDao1Bean lTestDao1Bean : pBeanList)
			logger.info(testDao1.getBeanMeta().formatAsJson(lTestDao1Bean));
		logger.info("#######");
	}

	public void test1(Connection pConnection) throws Exception {
		PreparedStatement lStatement = null;
		ResultSet lResultSet = null;
		long lCurrentTime = 1581145416894l + 86400000;
		try {
			java.sql.Time lTime = new java.sql.Time(lCurrentTime);
			//lStatement = pConnection.prepareStatement("UPDATE TestDao1 SET TD1TimeColumn = ? WHERE TD1Pk1 = ? AND TD1Pk2 = ?");
			lStatement = pConnection.prepareStatement("SELECT * FROM TestDao1 WHERE TD1TimeColumn = ? AND TD1Pk1 = ? AND TD1Pk2 = ?");
			//lStatement.setObject(1, lTime);
			lStatement.setObject(1, new java.sql.Timestamp(new SimpleDateFormat("HH:mm:ss").parse("12:33:35").getTime()));
			//lStatement.setObject(1, "12:33:35");//FormatHelper.getDisplay("HH:mm:ss.SSS", lTime)
			lStatement.setObject(2, "A2");
			lStatement.setObject(3, "B2");
			/*int lCount = lStatement.executeUpdate();
			logger.info("updatecount " + lCount);*/
			lResultSet = lStatement.executeQuery();
			if (lResultSet.next())
				logger.info("Found " + lResultSet.getObject(1));
		} finally {
			if (lResultSet != null)
				lResultSet.close();
			if (lStatement != null)
				lStatement.close();
		}
	}
	@Override
	public void onData(TestDao1Bean pBean, int pIndex) {
		logger.info("ONDATA " + pIndex);
		logger.info(testDao1.getBeanMeta().formatAsJson(pBean));
	}
	public static void main(String[] pArgs) throws Exception {
		Connection lConnection = null;
		BeanMetaFactory.createInstance(null);
		GenericDAOTest1 lGenericDAOTest1 = new GenericDAOTest1();
		try {
			lConnection = DBHelper.getInstance().getConnection();
//			lGenericDAOTest1.testInsert(lConnection, 1);
//			lGenericDAOTest1.testInsert(lConnection, 2);
//			lGenericDAOTest1.testUpdate(lConnection, 1);
//			lGenericDAOTest1.testUpdate(lConnection, 2);
//			lGenericDAOTest1.testDelete(lConnection, 1);
//			lGenericDAOTest1.testDelete(lConnection, 2);
//			lGenericDAOTest1.testFindByPrimaryKey(lConnection, 2);
//			lGenericDAOTest1.testFindBean(lConnection);
//			lGenericDAOTest1.testFindList(lConnection);
			lGenericDAOTest1.test1(lConnection);
		} finally {
			if (lConnection != null)
				lConnection.close();
		}
	}
}
