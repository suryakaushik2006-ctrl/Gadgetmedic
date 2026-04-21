
package com.xlx.samplen.test.bean;

import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Timestamp;
import com.xlx.commonn.IKeyValEnumInterface;

public class CountryStateBean {
    public enum Size implements IKeyValEnumInterface<Long>{
        Small(Long.valueOf(1),"Small"),Medium(Long.valueOf(2),"Medium"),Large(Long.valueOf(3),"Large");
        
        private final Long code;
        private final String desc;
        private Size(Long pCode, String pDesc) {
            code = pCode;
            desc = pDesc;
        }
        public Long getCode() {
            return code;
        }
        public String toString() {
        	return desc;
        }
    }

    private String countryCode;
    private String stateCode;
    private String name;
    private Date formationDate;
    private BigDecimal gdp;
    private Size size;
    private Long recordCreator;
    private Timestamp recordCreateTime;
    private Long recordUpdator;
    private Timestamp recordUpdateTime;
    private Long recordVersion;

    public String getCountryCode() {
        return countryCode;
    }

    public void setCountryCode(String pCountryCode) {
        countryCode = pCountryCode;
    }

    public String getStateCode() {
        return stateCode;
    }

    public void setStateCode(String pStateCode) {
        stateCode = pStateCode;
    }

    public String getName() {
        return name;
    }

    public void setName(String pName) {
        name = pName;
    }

    public Date getFormationDate() {
        return formationDate;
    }

    public void setFormationDate(Date pFormationDate) {
        formationDate = pFormationDate;
    }

    public BigDecimal getGdp() {
        return gdp;
    }

    public void setGdp(BigDecimal pGdp) {
        gdp = pGdp;
    }

    public Size getSize() {
        return size;
    }

    public void setSize(Size pSize) {
        size = pSize;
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