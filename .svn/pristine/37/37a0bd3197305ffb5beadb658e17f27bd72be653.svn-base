package com.xlx.sqlparser;

import org.apache.commons.lang.StringUtils;

public class UpdateSqlParser implements IBaseSqlParser {
	public static final String KEYWORD_UPDATE = "UPDATE";
	public static final String KEYWORD_SET = "SET";
	public static final String KEYWORD_WHERE = "WHERE";
	
	private String tableName;
	private String setClause;
	private String whereClause;
	
	public UpdateSqlParser() {
		super();
	}
	
	public String getTableName() {
		return tableName;
	}

	public void setTableName(String pTableName) {
		tableName = pTableName;
	}

	public String getSetClause() {
		return setClause;
	}

	public void setSetClause(String pSetClause) {
		setClause = pSetClause;
	}

	public String getWhereClause() {
		return whereClause;
	}

	public void setWhereClause(String pWhereClause) {
		whereClause = pWhereClause;
	}
	
	@Override
	public void setSql(String pSql, String pUpperSql) throws Exception {
		int lSetPos = IBaseSqlParser.indexOfWord(pUpperSql, KEYWORD_SET, 0);
		if (lSetPos < 0)
			throw new Exception("Invalid update sql since it does contain keyword 'SET' : " + pSql);
		int lWherePos = IBaseSqlParser.indexOfWord(pUpperSql, KEYWORD_WHERE, 0);
		if (lWherePos < 0) // technically u may have sql updtes without where clause updating full tables. but still restricting them
			throw new Exception("Invalid update sql since it does contain keyword 'WHERE' : " + pSql);
		
		tableName = pSql.substring(KEYWORD_UPDATE.length(), lSetPos).trim();
		setClause = pSql.substring(lSetPos + KEYWORD_SET.length(), lWherePos).trim();
		whereClause = pSql.substring(lWherePos + KEYWORD_WHERE.length()).trim();
	}

	@Override
	public String getSql() {
		StringBuilder lSql = new StringBuilder();
		lSql.append(KEYWORD_UPDATE).append(SPACE).append(tableName).append(SPACE)
			.append(KEYWORD_SET).append(SPACE).append(setClause).append(SPACE).append(KEYWORD_WHERE).append(SPACE).append(whereClause);
		return lSql.toString();
	}
}
