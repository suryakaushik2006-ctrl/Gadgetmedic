package com.xlx.sqlparser;

import org.apache.commons.lang.StringUtils;

public class SqlParserFactory {
	private static SqlParserFactory theInstance;
	
	public static SqlParserFactory getInstance() {
		if (theInstance == null) {
			synchronized (SqlParserFactory.class) {
				if (theInstance == null)
					theInstance = new SqlParserFactory();
			}
		}
		return theInstance;
	}
	
	public IBaseSqlParser parseSql(String pSql) throws Exception {
		String lSql = pSql==null?null:pSql.trim();
		if (StringUtils.isBlank(lSql))
			return null;
		String lUpperSql = lSql.toUpperCase();
		IBaseSqlParser lSqlParser = null;
		if (lUpperSql.startsWith(SelectSqlParser.KEYWORD_SELECT))
			lSqlParser = new SelectSqlParser();
		else if (lUpperSql.startsWith(InsertSqlParser.KEYWORD_INSERT))
			lSqlParser = new InsertSqlParser();
		else if (lUpperSql.startsWith(UpdateSqlParser.KEYWORD_UPDATE))
			lSqlParser = new UpdateSqlParser();
		else
			throw new Exception("Invalid sql. " + pSql);
		lSqlParser.setSql(lSql, lUpperSql);
		return lSqlParser;
	}
}
