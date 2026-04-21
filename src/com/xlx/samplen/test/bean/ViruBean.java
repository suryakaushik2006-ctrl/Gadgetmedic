
package com.xlx.samplen.test.bean;

import java.math.BigDecimal;
import java.sql.Date;
import com.xlx.commonn.IKeyValEnumInterface;

public class ViruBean {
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
    public enum FavSport implements IKeyValEnumInterface<String>{
        Cricket("C","Cricket"),Foot_Ball("F","Foot Ball");
        
        private final String code;
        private final String desc;
        private FavSport(String pCode, String pDesc) {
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
    private String firstName;
    private String lastName;
    private Gender gender;
    private Long age;
    private BigDecimal salary;
    private Date dateOfBirth;
    private String mobile;
    private FavSport favSport;

    public Long getId() {
        return id;
    }

    public void setId(Long pId) {
        id = pId;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String pFirstName) {
        firstName = pFirstName;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String pLastName) {
        lastName = pLastName;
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

    public BigDecimal getSalary() {
        return salary;
    }

    public void setSalary(BigDecimal pSalary) {
        salary = pSalary;
    }

    public Date getDateOfBirth() {
        return dateOfBirth;
    }

    public void setDateOfBirth(Date pDateOfBirth) {
        dateOfBirth = pDateOfBirth;
    }

    public String getMobile() {
        return mobile;
    }

    public void setMobile(String pMobile) {
        mobile = pMobile;
    }

    public FavSport getFavSport() {
        return favSport;
    }

    public void setFavSport(FavSport pFavSport) {
        favSport = pFavSport;
    }

	@Override
	public String toString() {
		return super.toString();
	}
}