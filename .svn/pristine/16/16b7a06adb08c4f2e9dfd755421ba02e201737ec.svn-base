package com.xlx.sqlparser;

import org.apache.commons.lang.StringUtils;

public class InsertSqlParser implements IBaseSqlParser {
	public static final String KEYWORD_INSERT = "INSERT";
	public static final String KEYWORD_INTO = "INTO";
	public static final String KEYWORD_VALUES = "VALUES";
	
	private String tableName;
	private String columnNames;
	private String columnValues;
	
	public InsertSqlParser() {
		super();
	}
	
	public String getTableName() {
		return tableName;
	}

	public void setTableName(String pTableName) {
		tableName = pTableName;
	}

	public String getColumnNames() {
		return columnNames;
	}

	public void setColumnNames(String pColumnNames) {
		columnNames = pColumnNames;
	}

	public String getColumnValues() {
		return columnValues;
	}

	public void setColumnValues(String pColumnValues) {
		columnValues = pColumnValues;
	}

	@Override
	public void setSql(String pSql, String pUpperSql) throws Exception {
		int lIntoPos = pUpperSql.indexOf(KEYWORD_INTO);
		if (lIntoPos < 0)
			throw new Exception("Invalid insert sql since it does contain keyword 'INTO' : " + pSql);
		int lValuesPos = IBaseSqlParser.indexOfWord(pUpperSql, KEYWORD_VALUES, lIntoPos);
		if (lValuesPos < 0)
			throw new Exception("Invalid insert sql since it does contain keyword 'VALUES' : " + pSql);
		
		// round bracket start
		int lRoundBracketStartPos = pUpperSql.indexOf(BRACKET_OPEN);
		if (lRoundBracketStartPos < 0)
			throw new Exception("Invalid insert sql since it does not have round open bracket : " + pSql);
		if (lRoundBracketStartPos < lValuesPos) {
			// sql has column names. should have close bracket after round bracket and values clause after round bracket
			int lRoundBracketClosePos = pUpperSql.indexOf(BRACKET_CLOSE, lRoundBracketStartPos);
			if (lRoundBracketClosePos < 0)
				throw new Exception("Invalid insert sql since it does not have round close bracket corresponding to column names clause : " + pSql);
			tableName = pSql.substring(lIntoPos + KEYWORD_INTO.length(), lRoundBracketStartPos).trim();
			columnNames = pSql.substring(lRoundBracketStartPos + 1, lRoundBracketClosePos);
			
			// round bracket start for values clause
			lRoundBracketStartPos = pUpperSql.indexOf(BRACKET_OPEN, lValuesPos);
			if (lRoundBracketStartPos < 0)
				throw new Exception("Invalid insert sql since it does not have round open bracket corresponding to values clause : " + pSql);
		} else { // no column names clause
			tableName = pSql.substring(lIntoPos + KEYWORD_INTO.length(), lValuesPos).trim();
			columnNames = null;
		}
		// values clause
		int lRoundBracketClosePos = pUpperSql.lastIndexOf(BRACKET_CLOSE);
		if ((lRoundBracketClosePos < 0) || (lRoundBracketClosePos < lRoundBracketStartPos))
			throw new Exception("Invalid insert sql since it does not have round close bracket corresponding to values clause : " + pSql);
		columnValues = pSql.substring(lRoundBracketStartPos + 1, lRoundBracketClosePos);
	}

	@Override
	public String getSql() {
		StringBuilder lSql = new StringBuilder();
		lSql.append(KEYWORD_INSERT).append(SPACE).append(KEYWORD_INTO).append(SPACE).append(tableName).append(SPACE);
		if (StringUtils.isNotBlank(columnNames))
			lSql.append(BRACKET_OPEN).append(columnNames).append(BRACKET_CLOSE).append(SPACE);
		lSql.append(KEYWORD_VALUES).append(SPACE).append(BRACKET_OPEN).append(columnValues).append(BRACKET_CLOSE);
		return lSql.toString();
	}
}
