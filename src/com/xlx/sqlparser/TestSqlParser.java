package com.xlx.sqlparser;

import java.io.File;
import java.util.ArrayList;
import java.util.List;

import org.apache.commons.io.FileUtils;
import org.apache.commons.lang.StringUtils;

import com.xlx.sqlparser.SelectSqlParser.JoinTable;

public class TestSqlParser {
	public static void testSelectSql() throws Exception {
		String[] lTestSqls = new String[] {
			"SELECT * FROM MENUITEMS M, MENUICONS I WHERE M.MIRECORDVERSION > 0 AND I.MCNRECORDVERSION > 0 AND M.MISTATUS = 'A' AND M.MIMCNID = I.MCNID AND M.MIORGID = ? ORDER BY M.MISEQID "
//			, " select cola,colb, colc from\r\nWHEREtablea WHERE\rcola=1 and (colb=2 or colc='x')"
//			, " select * from tablea,tableb WHERE cola=1 and colb=2"
//			, " select * from tablea left outer join tableb on colx=coly right outer join tablec on colz=colx and colm=coln full outer join tabled on colp=colx,tabled WHERE cola=1 and colb=2"
		};
		for (String lTestSql : lTestSqls) {
			SelectSqlParser lSelectSqlParser = new SelectSqlParser();
			lTestSql = lTestSql.trim();
			lSelectSqlParser.setSql(lTestSql, lTestSql.toUpperCase());
			
			lSelectSqlParser.setWhereClause(lSelectSqlParser.getWhereClause() + " and ORGID=9999 ");
			String lNewSql = lSelectSqlParser.getSql();
			
			System.out.println(">>"+lTestSql);
			System.out.println(lNewSql);
			/*List<String> lWords = IBaseSqlParser.splitWordsWithDelimiter(lTestSql);
			System.out.println(lTestSql);
			for (int lPtr=0;lPtr<lWords.size();lPtr++)
				System.out.println("\t" + lPtr + ":" + lWords.get(lPtr));*/
		}
		
/*		String[] lTables = new String[] {
			//"tablea,tableb"
			 " tablea, tableb \r,\n tablec left\r\nouter   join tabled on cola=colb and colc = 2 inner join tablee on cole=colf"
		};
		
		for (String lString : lTables) {
			List<JoinTable> lList = SelectSqlParser.parseJoinTableList(lString.trim());
			System.out.println("---\r\n" + lString);
			for (JoinTable lJoinTable : lList) {
				System.out.println("\t >> " + lJoinTable.tableName + " " + lJoinTable.joinType + " " + lJoinTable.joinClause);
			}
		}*/
			
	}

	public static void testInsertSql() throws Exception {
		String[] lTestSqls = new String[] {
				"INSERT INTO TABLEA VALUES(1,2,3,4)"
			, "Insert into TableB  values ('1','2',to_date(''))"
			, "Insert into TableB ( COLVALUES ,colb,colc) values ('1','2',to_date(''))"
			, "Insert into TableB( COLVALUES ,colb,colc) values ('1','2',to_date(''))"
			, "Insert into TableB ( COLVALUES ,colb,colc) values('1','2',to_date(''))"
			, "Insert into TableB\r\n( COLVALUES ,colb,colc) values\r\n('1','2',to_date(''))"
		}; 
		for (String lTestSql : lTestSqls) {
			InsertSqlParser lInsertSqlParser = new InsertSqlParser();
			lTestSql = lTestSql.trim();
			lInsertSqlParser.setSql(lTestSql, lTestSql.toUpperCase());

			if (StringUtils.isNotBlank(lInsertSqlParser.getColumnNames()))
				lInsertSqlParser.setColumnNames(lInsertSqlParser.getColumnNames() + ",ORGID,DEVICEID");
			lInsertSqlParser.setColumnValues(lInsertSqlParser.getColumnValues() + ", 9999, 'DEVID0001'");
			String lNewSql = lInsertSqlParser.getSql();
			
			System.out.println(lTestSql);
			System.out.println(lNewSql);
		}
	}

	public static void testUpdateSql() throws Exception {
		String[] lTestSqls = new String[] {
			" update TABLEA set col1=a,col2=to_date(''),col3 where col3=1 and col4=2"
			, " update SET_WHERE_TABLEA set COL_SET_WHERE =a, WHERE_COL =to_date(''),col3=2 where WHERE_COL3=1 and WHERE=2"
		};
		for (String lTestSql : lTestSqls) {
			UpdateSqlParser lUpdateSqlParser = new UpdateSqlParser();
			lTestSql = lTestSql.trim();
			lUpdateSqlParser.setSql(lTestSql, lTestSql.toUpperCase());
			
			lUpdateSqlParser.setSetClause(lUpdateSqlParser.getSetClause() + ", ORGID=9999,DEVICEID='YYYY'");
			lUpdateSqlParser.setWhereClause(lUpdateSqlParser.getWhereClause() + " AND ORGID=8888 AND DEVICEID='XXXX'");
			String lNewSql = lUpdateSqlParser.getSql();
			
			System.out.println(lTestSql);
			System.out.println(lNewSql);
		}
	}
	
	public static void testSql() throws Exception {
		String lContents = FileUtils.readFileToString(new File("d:\\temp\\sqls.txt"));
		String[] lSqls = StringUtils.split(lContents, "~");
		String[] lParsedSqls = new String[lSqls.length];
		for (int lPtr=0;lPtr<lSqls.length;lPtr++) {
			String lSql = lSqls[lPtr];
			IBaseSqlParser lSqlParser = SqlParserFactory.getInstance().parseSql(lSql);
			if (lSqlParser instanceof InsertSqlParser) {
				InsertSqlParser lInsertSqlParser = (InsertSqlParser)lSqlParser;
				String lColumnsClause = null;
				String lValuesClause = null;
				if ("BILLS".equalsIgnoreCase(lInsertSqlParser.getTableName())) {
					lColumnsClause = ",BLOrgId,BLDeviceId";
					lValuesClause = ",9999,'devid000001'";
				} else if ("BILLORDERS".equalsIgnoreCase(lInsertSqlParser.getTableName())) {
					lColumnsClause = ",BOOrgId,BODeviceId";
					lValuesClause = ",9999,'devid000001'";
				}
				if ((lColumnsClause != null) && (lInsertSqlParser.getColumnNames() != null))
					lInsertSqlParser.setColumnNames(lInsertSqlParser.getColumnNames() + lColumnsClause);
				if (lValuesClause != null)
					lInsertSqlParser.setColumnValues(lInsertSqlParser.getColumnValues() + lValuesClause);
			} else if (lSqlParser instanceof UpdateSqlParser) {
				UpdateSqlParser lUpdateSqlParser = (UpdateSqlParser)lSqlParser;
				String lWhereClause = null;
				if ("BILLS".equalsIgnoreCase(lUpdateSqlParser.getTableName())) {
					lWhereClause = "BLOrgId = 9999 AND BLDeviceId = 'devid000001'";
				} else if ("BILLORDERS".equalsIgnoreCase(lUpdateSqlParser.getTableName())) {
					lWhereClause = "BOOrgId = 9999 AND BODeviceId = 'devid000001'";
				}
				if (lWhereClause != null) {
					if (lUpdateSqlParser.getWhereClause() == null)
						lUpdateSqlParser.setWhereClause(" WHERE " + lWhereClause);
					else
						lUpdateSqlParser.setWhereClause(lUpdateSqlParser.getWhereClause() + " AND " + lWhereClause);
				}
			
			} else if (lSqlParser instanceof SelectSqlParser) {
				SelectSqlParser lSelectSqlParser = (SelectSqlParser)lSqlParser;
				List<String> lWhereClauses = new ArrayList<String>();
				for (JoinTable lJoinTable : lSelectSqlParser.getJoinTableList()) {
					if ("BILLS".equalsIgnoreCase(lJoinTable.getTableName())) {
						lWhereClauses.add("BLOrgId = 9999 AND BLDeviceId = 'devid000001'");
					} else if ("BILLORDERS".equalsIgnoreCase(lJoinTable.getTableName())) {
						lWhereClauses.add("BOOrgId = 9999 AND BODeviceId = 'devid000001'");
					}
				}
				if (!lWhereClauses.isEmpty()) {
					String lWhereClause = StringUtils.join(lWhereClauses, " AND ");
					if (lSelectSqlParser.getWhereClause() == null)
						lSelectSqlParser.setWhereClause(" WHERE " + lWhereClause);
					else
						lSelectSqlParser.setWhereClause(lSelectSqlParser.getWhereClause() + " AND " + lWhereClause);
				}
			}
			lParsedSqls[lPtr] = lSqlParser.getSql();
		}
		FileUtils.writeStringToFile(new File("d:\\temp\\parsedsqls.txt"), StringUtils.join(lParsedSqls, "\r\n~\r\n"));
	}
	
	public static void main(String[] pArgs) throws Exception {
		//testSelectSql();
		//testInsertSql();
		//testUpdateSql();
		testSql();
	}
}
