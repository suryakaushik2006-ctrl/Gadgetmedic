package com.xlx.sqlparser;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import org.apache.commons.lang.StringUtils;

public interface IBaseSqlParser {
	public static final char SPACE = ' ';
	public static final char COMMA = ',';
	public static final char CARRIAGE_RETURN = '\r';
	public static final char NEW_LINE = '\n';
	public static final char BRACKET_OPEN = '(';
	public static final char BRACKET_CLOSE = ')';

	public void setSql(String pSql, String pUpperSql) throws Exception;
	public String getSql();
	
	/**
	 * Returns actual index of a word. A word is identified by begin and end boundaries. 
	 * A begin boundary character can be one of ' ', \r', '\n', ')' or no character
	 * An end boundary character can be one of ' ', \r', '\n', '(' or no character
	 * @param pInputString
	 * @param pSearchWord
	 * @param pFromIndex
	 * @return
	 */
	public static int indexOfWord(String pInputString, String pSearchWord, int pFromIndex) {
		int lStartIndex = pFromIndex>0?pFromIndex:0;
		int lIndex = -1;
		int lWordLength = pSearchWord.length();
		int lInputLength = pInputString.length();
		while ((lIndex = pInputString.indexOf(pSearchWord, lStartIndex)) >= 0) {
			lStartIndex = lIndex + lWordLength;
			// check begin boundary character
			if (lIndex > 0) {
				char lBeginBoundary = pInputString.charAt(lIndex - 1);
				if ((lBeginBoundary != SPACE) && (lBeginBoundary != CARRIAGE_RETURN) && (lBeginBoundary != NEW_LINE)
						 && (lBeginBoundary != BRACKET_CLOSE))
					continue;
			}
			// check end boundary character
			int lEndIndex = lIndex + lWordLength;
			if (lEndIndex < lInputLength) {
				char lEndBoundary = pInputString.charAt(lEndIndex);
				if ((lEndBoundary != SPACE) && (lEndBoundary != CARRIAGE_RETURN) && (lEndBoundary != NEW_LINE)
						 && (lEndBoundary != BRACKET_OPEN))
					continue;
			}
			break;
		}
		return lIndex;
	}
	
	public static List<String> splitWordsWithDelimiter(String pSentence) {
		// split in words
		List<String> lWords = new ArrayList<String>();
		Pattern lPattern = Pattern.compile("\\s|,|\\(|\\)");
		Matcher lMatcher = lPattern.matcher(pSentence);
		int lLastMatch = 0;
		while (lMatcher.find()) {
			lWords.add(pSentence.substring(lLastMatch, lMatcher.start()));
			String lDelimiter = lMatcher.group().trim();
			lWords.add(lDelimiter);
			lLastMatch = lMatcher.end();
		}
		lWords.add(pSentence.substring(lLastMatch));
		return lWords;
	}
}
