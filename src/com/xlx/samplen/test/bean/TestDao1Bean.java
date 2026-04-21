
package com.xlx.samplen.test.bean;

import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Time;
import java.sql.Timestamp;

public class TestDao1Bean {

    private String pk1;
    private String pk2;
    private String strColumn;
    private String strColumnOpt;
    private Long intColumn;
    private Long intColumnOpt;
    private BigDecimal decColumn;
    private BigDecimal decColumnOpt;
    private Date dateColumn;
    private Date dateColumnOpt;
    private Time timeColumn;
    private Time timeColumnOpt;
    private Timestamp dateTimeColumn;
    private Timestamp dateTimeColumnOpt;
    private Long recordCreator;
    private Timestamp recordCreateTime;
    private Long recordUpdator;
    private Timestamp recordUpdateTime;
    private Long recordVersion;

    public String getPk1() {
        return pk1;
    }

    public void setPk1(String pPk1) {
        pk1 = pPk1;
    }

    public String getPk2() {
        return pk2;
    }

    public void setPk2(String pPk2) {
        pk2 = pPk2;
    }

    public String getStrColumn() {
        return strColumn;
    }

    public void setStrColumn(String pStrColumn) {
        strColumn = pStrColumn;
    }

    public String getStrColumnOpt() {
        return strColumnOpt;
    }

    public void setStrColumnOpt(String pStrColumnOpt) {
        strColumnOpt = pStrColumnOpt;
    }

    public Long getIntColumn() {
        return intColumn;
    }

    public void setIntColumn(Long pIntColumn) {
        intColumn = pIntColumn;
    }

    public Long getIntColumnOpt() {
        return intColumnOpt;
    }

    public void setIntColumnOpt(Long pIntColumnOpt) {
        intColumnOpt = pIntColumnOpt;
    }

    public BigDecimal getDecColumn() {
        return decColumn;
    }

    public void setDecColumn(BigDecimal pDecColumn) {
        decColumn = pDecColumn;
    }

    public BigDecimal getDecColumnOpt() {
        return decColumnOpt;
    }

    public void setDecColumnOpt(BigDecimal pDecColumnOpt) {
        decColumnOpt = pDecColumnOpt;
    }

    public Date getDateColumn() {
        return dateColumn;
    }

    public void setDateColumn(Date pDateColumn) {
        dateColumn = pDateColumn;
    }

    public Date getDateColumnOpt() {
        return dateColumnOpt;
    }

    public void setDateColumnOpt(Date pDateColumnOpt) {
        dateColumnOpt = pDateColumnOpt;
    }

    public Time getTimeColumn() {
        return timeColumn;
    }

    public void setTimeColumn(Time pTimeColumn) {
        timeColumn = pTimeColumn;
    }

    public Time getTimeColumnOpt() {
        return timeColumnOpt;
    }

    public void setTimeColumnOpt(Time pTimeColumnOpt) {
        timeColumnOpt = pTimeColumnOpt;
    }

    public Timestamp getDateTimeColumn() {
        return dateTimeColumn;
    }

    public void setDateTimeColumn(Timestamp pDateTimeColumn) {
        dateTimeColumn = pDateTimeColumn;
    }

    public Timestamp getDateTimeColumnOpt() {
        return dateTimeColumnOpt;
    }

    public void setDateTimeColumnOpt(Timestamp pDateTimeColumnOpt) {
        dateTimeColumnOpt = pDateTimeColumnOpt;
    }

    public Long getRecordCreator() {
        return recordCreator;
    }

    public void setRecordCreator(Long pRecordCreator) {
        recordCreator = pRecordCreator;
    }

    public Timestamp getRecordCreateTime() {
        return recordCreateTime;
    }

    public void setRecordCreateTime(Timestamp pRecordCreateTime) {
        recordCreateTime = pRecordCreateTime;
    }

    public Long getRecordUpdator() {
        return recordUpdator;
    }

    public void setRecordUpdator(Long pRecordUpdator) {
        recordUpdator = pRecordUpdator;
    }

    public Timestamp getRecordUpdateTime() {
        return recordUpdateTime;
    }

    public void setRecordUpdateTime(Timestamp pRecordUpdateTime) {
        recordUpdateTime = pRecordUpdateTime;
    }

    public Long getRecordVersion() {
        return recordVersion;
    }

    public void setRecordVersion(Long pRecordVersion) {
        recordVersion = pRecordVersion;
    }

	@Override
	public String toString() {
		return super.toString();
	}
}