package com.xlx.commonn;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.xlx.common.utilities.DBHelper;
import com.xlx.samplen.test.bean.PersonBean;

public class GenericDAOTest implements ResultSetListener<PersonBean> {
	private static final String NORMALSQL = "SELECT * FROM Persons WHERE PERRecordVersion > 0 AND PERId = 4 AND PERFirstName = 'asdf' AND PERSalary = 10000" 
			+ " AND PERDateOfBirth = '2020-01-01'"
			+ " AND PERBedTime = '13:14:15'"
			;
	private static final String PARAMETERISEDSQL = "SELECT * FROM Persons WHERE PERRecordVersion > 0 AND PERId = ? AND PERFirstName = ? AND PERSalary = ?" 
			+ " AND PERDateOfBirth = ?"
			+ " AND PERBedTime = ?"
			;
	private static List<Object> PARAMVALUES;		
	static {
		PARAMVALUES = new ArrayList<Object>(); 
		PARAMVALUES.add(new Long(4));
		PARAMVALUES.add("asdf");
		PARAMVALUES.add(new BigDecimal(10000));
		PARAMVALUES.add(new java.sql.Date(120,0,1));
		PARAMVALUES.add("13:14:15");
	}

	private GenericDAO<PersonBean> personDAO;
	public GenericDAOTest() {
		super();
		personDAO = new GenericDAO<PersonBean>(PersonBean.class);
	}
	
	private void testfindBeanUsingSqlNormal(Connection pConnection) throws Exception {
		PersonBean lPersonBean = personDAO.findBean(pConnection, NORMALSQL);
		if (lPersonBean == null)
			System.out.println("Record not found");
		else
			System.out.println(lPersonBean.getId() + " " + lPersonBean.getFirstName());
	}
	
	private void testfindBeanUsingSqlPrepared(Connection pConnection) throws Exception {
		PersonBean lPersonBean = personDAO.findBeanUsingPrepared(pConnection, PARAMETERISEDSQL, PARAMVALUES);
		if (lPersonBean == null)
			System.out.println("Record not found");
		else
			System.out.println(lPersonBean.getId() + " " + lPersonBean.getFirstName());
	
	}
	
	private void testfindListUsingSqlNormal(Connection pConnection) throws Exception {
		List<PersonBean> lList = null;
		lList = personDAO.findListFromSql(pConnection, NORMALSQL, 0);
		System.out.println("Record count " + lList.size());
		for (PersonBean lPersonBean : lList)
			System.out.println(lPersonBean.getId() + " " + lPersonBean.getFirstName());
	}
	private void testfindListUsingSqlNormal(Connection pConnection, ResultSetListener<PersonBean> pListener) throws Exception {
		personDAO.findListFromSql(pConnection, NORMALSQL, 0, pListener);
	}
	
	private void testfindListUsingSqlPrepared(Connection pConnection) throws Exception {
		List<PersonBean> lList = null;
		lList = personDAO.findListFromSqlUsingPrepared(pConnection, PARAMETERISEDSQL, PARAMVALUES, 0);
		System.out.println("Record count " + lList.size());
		for (PersonBean lPersonBean : lList)
			System.out.println(lPersonBean.getId() + " " + lPersonBean.getFirstName());
	}
	private void testfindListUsingSqlPrepared(Connection pConnection, ResultSetListener<PersonBean> pListener) throws Exception {
		personDAO.findListFromSqlUsingPrepared(pConnection, PARAMETERISEDSQL, PARAMVALUES, 0, pListener);
	}

	
	private void test2(Connection pConnection) throws Exception {
        PreparedStatement lStatement = null;
        ResultSet lResultSet = null;
		String lSql = "SELECT * FROM Persons WHERE PERRecordVersion > 0 " 
		+ " AND PERBedTime = ?"
		;
		List<Object> lParamValues = new ArrayList<Object>(); 
		lParamValues.add(new java.sql.Time(13, 14, 15));
        try
        {
            lStatement = pConnection.prepareStatement(lSql);
            //lStatement.setTimestamp(1, new java.sql.Timestamp(System.currentTimeMillis()));
            lStatement.setObject(1, "13:14:15");
            lResultSet = lStatement.executeQuery();
            if (lResultSet.next())
            	System.out.println("Found");
            else
            	System.out.println("Not Found");
        }
        finally
        {
            if (lResultSet != null)
                lResultSet.close();
            if (lStatement != null)
                lStatement.close();
        }
	}
	
	@Override
	public void onData(PersonBean pBean, int pIndex) {
		System.out.println(pIndex + " : " + pBean.getId() + " " + pBean.getFirstName());
	}
	public static void main(String[] pArgs) throws Exception {
		BeanMetaFactory.createInstance(null);
		Connection lConnection = null;
		GenericDAOTest lGenericDAOTest = new GenericDAOTest();
		try {
			lConnection = DBHelper.getInstance().getConnection();
			//lGenericDAOTest.testfindBeanUsingSqlNormal(lConnection);
			//lGenericDAOTest.testfindBeanUsingSqlPrepared(lConnection);
			//lGenericDAOTest.testfindListUsingSqlNormal(lConnection);
			//lGenericDAOTest.testfindListUsingSqlNormal(lConnection, lGenericDAOTest);
			//lGenericDAOTest.testfindListUsingSqlPrepared(lConnection);
			//lGenericDAOTest.testfindListUsingSqlPrepared(lConnection, lGenericDAOTest);
		} finally {
			if (lConnection != null)
				lConnection.close();
		}
	}

}
