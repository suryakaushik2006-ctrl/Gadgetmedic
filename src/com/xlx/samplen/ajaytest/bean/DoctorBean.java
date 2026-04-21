
package com.xlx.samplen.ajaytest.bean;

import java.math.BigDecimal;
import java.sql.Date;
import com.xlx.commonn.IKeyValEnumInterface;

public class DoctorBean {
    public enum Gender implements IKeyValEnumInterface<String>{
        M("M","M"),F("F","F");
        
        private final String code;
        private final String desc;
        private Gender(String pCode, String pDesc) {
            code = pCode;
            desc = pDesc;
        }
        public String getCode() {
            return code;
        }
        public String toString() {
        	return desc;
        }
    }

    private Long id;
    private String fname;
    private String sname;
    private Gender gender;
    private Long age;
    private Date dob;
    private BigDecimal salary;

    public Long getId() {
        return id;
    }

    public void setId(Long pId) {
        id = pId;
    }

    public String getFname() {
        return fname;
    }

    public void setFname(String pFname) {
        fname = pFname;
    }

    public String getSname() {
        return sname;
    }

    public void setSname(String pSname) {
        sname = pSname;
    }

    public Gender getGender() {
        return gender;
    }

    public void setGender(Gender pGender) {
        gender = pGender;
    }

    public Long getAge() {
        return age;
    }

    public void setAge(Long pAge) {
        age = pAge;
    }

    public Date getDob() {
        return dob;
    }

    public void setDob(Date pDob) {
        dob = pDob;
    }

    public BigDecimal getSalary() {
        return salary;
    }

    public void setSalary(BigDecimal pSalary) {
        salary = pSalary;
    }

	@Override
	public String toString() {
		return super.toString();
	}
}