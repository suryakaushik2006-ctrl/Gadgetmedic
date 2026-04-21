package com.xlx.sqlparser;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import org.apache.commons.lang.StringUtils;

public class SelectSqlParser implements IBaseSqlParser {
	public static final String KEYWORD_SELECT = "SELECT";
	public static final String KEYWORD_FROM = "FROM";
	public static final String KEYWORD_WHERE = "WHERE";
	public static final String KEYWORD_GROUP = "GROUP";
	public static final String KEYWORD_ORDER = "ORDER";
	public static final String KEYWORD_HAVING = "HAVING";
	public static final String KEYWORD_LEFT = "LEFT";
	public static final String KEYWORD_RIGHT = "RIGHT";
	public static final String KEYWORD_FULL = "FULL";
	public static final String KEYWORD_OUTER = "OUTER";
	public static final String KEYWORD_INNER = "INNER";
	public static final String KEYWORD_JOIN = "JOIN";
	public static final String KEYWORD_ON = "ON";
	public static final String KEYWORD_COMMA = ",";

	private enum ParseStage {
		JOINTYPE, TABLE, JOINCLAUSE
	}
	private List<JoinTable> joinTableList;
	private String columnList;
	private String whereClause;
	private String groupClause;
	private String orderClause;
	private String havingClause;
	
	public SelectSqlParser() {
		super();
	}

	public List<JoinTable> getJoinTableList() {
		return joinTableList;
	}

	public void setJoinTableList(List<JoinTable> pJoinTableList) {
		joinTableList = pJoinTableList;
	}

	public String getColumnList() {
		return columnList;
	}

	public void setColumnList(String pColumnList) {
		columnList = pColumnList;
	}

	public String getWhereClause() {
		return whereClause;
	}

	public void setWhereClause(String pWhereClause) {
		whereClause = pWhereClause;
	}

	public String getGroupClause() {
		return groupClause;
	}

	public void setGroupClause(String pGroupClause) {
		groupClause = pGroupClause;
	}

	public String getOrderClause() {
		return orderClause;
	}

	public void setOrderClause(String pOrderClause) {
		orderClause = pOrderClause;
	}

	public String getHavingClause() {
		return havingClause;
	}

	public void setHavingClause(String pHavingClause) {
		havingClause = pHavingClause;
	}

	@Override
	public void setSql(String pSql, String pUpperSql) throws Exception {
		int lFromPos = pUpperSql.indexOf(KEYWORD_FROM);
		if (lFromPos < 0)
			throw new Exception("Invalid select sql since it does contain keyword 'FROM' : " + pSql);
		columnList = pSql.substring(KEYWORD_SELECT.length(), lFromPos).trim();
		if (StringUtils.isBlank(columnList))
			throw new Exception("Invalid select sql since it does contain column list : " + pSql);

		int lOffset = lFromPos;
		int lWherePos = IBaseSqlParser.indexOfWord(pUpperSql, KEYWORD_WHERE, lOffset);
		if (lWherePos >= 0)
			lOffset = lWherePos;
		int lGroupPos = IBaseSqlParser.indexOfWord(pUpperSql, KEYWORD_GROUP, lOffset);
		if (lGroupPos >= 0)
			lOffset = lGroupPos;
		int lHavingPos = IBaseSqlParser.indexOfWord(pUpperSql, KEYWORD_HAVING, lOffset);
		if (lHavingPos >= 0)
			lOffset = lHavingPos;
		int lOrderPos = IBaseSqlParser.indexOfWord(pUpperSql, KEYWORD_ORDER, lOffset);
		
		if (lWherePos >= 0) {
			int lEnd = lGroupPos;
			if (lEnd < 0) 
				lEnd = lOrderPos;
			whereClause = pSql.substring(lWherePos + KEYWORD_WHERE.length(), lEnd<0?pSql.length():lEnd).trim();
		}
		if (lGroupPos >= 0) {
			int lEnd = lHavingPos;
			if (lEnd < 0)
				lEnd = lOrderPos;
			groupClause = pSql.substring(lGroupPos + KEYWORD_GROUP.length(), lEnd<0?pSql.length():lEnd).trim();
			
			if (lHavingPos >= 0)
				havingClause = pSql.substring(lHavingPos + KEYWORD_HAVING.length(), lOrderPos<0?pSql.length():lOrderPos).trim();
		}
		if (lOrderPos >= 0)
			orderClause = pSql.substring(lOrderPos + KEYWORD_ORDER.length()).trim();
		
		// table
		joinTableList = parseJoinTableList(pSql.substring(lFromPos + KEYWORD_FROM.length(), lWherePos<0?pSql.length():lWherePos).trim());
	}

	@Override
	public String getSql() {
		StringBuilder lSql = new StringBuilder();
		lSql.append(KEYWORD_SELECT).append(SPACE).append(columnList).append(SPACE)
			.append(KEYWORD_FROM);
		//.append(joinTableList)
		if (joinTableList != null) {
			for (JoinTable lJoinTable : joinTableList) {
				if (lJoinTable.joinType != null)
					lSql.append(SPACE).append(lJoinTable.joinType);
				lSql.append(SPACE).append(lJoinTable.tableName);
				if (lJoinTable.tableAlias != null)
					lSql.append(SPACE).append(lJoinTable.tableAlias);
				if (lJoinTable.joinClause != null)
					lSql.append(SPACE).append(KEYWORD_ON).append(SPACE).append(lJoinTable.joinClause);
			}
		}
		if (StringUtils.isNotBlank(whereClause))
			lSql.append(SPACE).append(KEYWORD_WHERE).append(SPACE).append(whereClause);
		if (StringUtils.isNotBlank(groupClause))
			lSql.append(SPACE).append(KEYWORD_GROUP).append(SPACE).append(groupClause);
		if (StringUtils.isNotBlank(havingClause))
			lSql.append(SPACE).append(KEYWORD_HAVING).append(SPACE).append(havingClause);
		if (StringUtils.isNotBlank(orderClause))
			lSql.append(SPACE).append(KEYWORD_ORDER).append(SPACE).append(orderClause);
		return lSql.toString();
	}

	private static List<JoinTable> parseJoinTableList(String pTableClause) throws Exception{
		List<JoinTable> lList = new ArrayList<JoinTable>();
		List<String> lWords = IBaseSqlParser.splitWordsWithDelimiter(pTableClause);
		
		// first table without join information
		ParseStage lStage = ParseStage.TABLE; 
		JoinTable lJoinTable = new JoinTable();
		for (String lWord : lWords) {
			lWord = lWord.trim();
			if (lStage == ParseStage.JOINTYPE) {
				if (StringUtils.isNotBlank(lWord)) {
					if (lJoinTable.joinType == null)
						lJoinTable.joinType = lWord;
					else
						lJoinTable.joinType = lJoinTable.joinType + SPACE + lWord;
					String lUpperWord = lWord.toUpperCase();
					if (KEYWORD_COMMA.equals(lUpperWord) || KEYWORD_JOIN.equalsIgnoreCase(lUpperWord))
						lStage = ParseStage.TABLE;
				}
			} else if (lStage == ParseStage.TABLE) {
				if (StringUtils.isNotBlank(lWord)) {
					if (lJoinTable.tableName == null)
						lJoinTable.tableName = lWord;
					else {
						String lUpperWord = lWord.toUpperCase();
						if (KEYWORD_COMMA.equals(lUpperWord) || KEYWORD_LEFT.equals(lUpperWord) || KEYWORD_RIGHT.equals(lUpperWord) 
								|| KEYWORD_FULL.equals(lUpperWord) || KEYWORD_INNER.equals(lUpperWord)) {
							lList.add(lJoinTable);
							lJoinTable = new JoinTable();
							lJoinTable.joinType = lWord;
							if (KEYWORD_COMMA.equals(lUpperWord))
								lStage = ParseStage.TABLE;
							else
								lStage = ParseStage.JOINTYPE;
						} else if (KEYWORD_ON.equals(lUpperWord))
							lStage = ParseStage.JOINCLAUSE;
						else if (lJoinTable.tableAlias == null)
							lJoinTable.tableAlias = lWord;
					}
				}
			} else if (lStage == ParseStage.JOINCLAUSE) {
				String lUpperWord = lWord.toUpperCase();
				if (KEYWORD_COMMA.equals(lUpperWord) || KEYWORD_LEFT.equals(lUpperWord) || KEYWORD_RIGHT.equals(lUpperWord) 
						|| KEYWORD_FULL.equals(lUpperWord) || KEYWORD_INNER.equals(lUpperWord)) {
					lList.add(lJoinTable);
					lJoinTable = new JoinTable();
					lJoinTable.joinType = lWord;
					if (KEYWORD_COMMA.equals(lUpperWord))
						lStage = ParseStage.TABLE;
					else
						lStage = ParseStage.JOINTYPE;
				} else {
					if (lJoinTable.joinClause == null)
						lJoinTable.joinClause = lWord;
					else
						lJoinTable.joinClause = lJoinTable.joinClause + SPACE + lWord;
				}
			}
		}
		if (lJoinTable.tableName != null)
			lList.add(lJoinTable);
		return lList;
	}
	
	public static final class JoinTable {
		private String tableName;
		private String tableAlias;
		private String joinType;
		private String joinClause;
		
		public JoinTable() {
			super();
		}

		public String getTableName() {
			return tableName;
		}

		public String getTableAlias() {
			return tableAlias;
		}

		public String getJoinType() {
			return joinType;
		}

		public String getJoinClause() {
			return joinClause;
		}
		
	}
}
