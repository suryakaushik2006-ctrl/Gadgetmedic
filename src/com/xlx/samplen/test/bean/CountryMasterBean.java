
package com.xlx.samplen.test.bean;

import java.sql.Date;
import java.sql.Timestamp;
import java.util.List;
import com.xlx.commonn.IKeyValEnumInterface;

public class CountryMasterBean {
    public enum EconomyStatus implements IKeyValEnumInterface<Long>{
        Developed(Long.valueOf(1),"Developed"),Developing(Long.valueOf(2),"Developing"),Poor(Long.valueOf(3),"Poor");
        
        private final Long code;
        private final String desc;
        private EconomyStatus(Long pCode, String pDesc) {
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

    private String code;
    private String name;
    private Date independenceDate;
    private EconomyStatus economyStatus;
    private Long recordCreator;
    private Timestamp recordCreateTime;
    private Long recordUpdator;
    private Timestamp recordUpdateTime;
    private Long recordVersion;
    private List<CountryStateBean> stateList;

    public String getCode() {
        return code;
    }

    public void setCode(String pCode) {
        code = pCode;
    }

    public String getName() {
        return name;
    }

    public void setName(String pName) {
        name = pName;
    }

    public Date getIndependenceDate() {
        return independenceDate;
    }

    public void setIndependenceDate(Date pIndependenceDate) {
        independenceDate = pIndependenceDate;
    }

    public EconomyStatus getEconomyStatus() {
        return economyStatus;
    }

    public void setEconomyStatus(EconomyStatus pEconomyStatus) {
        economyStatus = pEconomyStatus;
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

    public List<CountryStateBean> getStateList() {
        return stateList;
    }

    public void setStateList(List<CountryStateBean> pStateList) {
        stateList = pStateList;
    }

	@Override
	public String toString() {
		return super.toString();
	}
}