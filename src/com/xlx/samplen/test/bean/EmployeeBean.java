
package com.xlx.samplen.test.bean;

import java.sql.Date;
import java.sql.Timestamp;
import com.xlx.samplen.AppConstants.EducationStatus;

public class EmployeeBean {

    private Long id;
    private String firstName;
    private String middleName;
    private String lastName;
    private String emailId;
    private String panNumber;
    private EducationStatus education;
    private Date dateOfBirth;
    private Long recordCreator;
    private Timestamp recordCreateTime;
    private Long recordUpdator;
    private Timestamp recordUpdateTime;
    private Long recordVersion;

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

    public String getMiddleName() {
        return middleName;
    }

    public void setMiddleName(String pMiddleName) {
        middleName = pMiddleName;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String pLastName) {
        lastName = pLastName;
    }

    public String getEmailId() {
        return emailId;
    }

    public void setEmailId(String pEmailId) {
        emailId = pEmailId;
    }

    public String getPanNumber() {
        return panNumber;
    }

    public void setPanNumber(String pPanNumber) {
        panNumber = pPanNumber;
    }

    public EducationStatus getEducation() {
        return education;
    }

    public void setEducation(EducationStatus pEducation) {
        education = pEducation;
    }

    public Date getDateOfBirth() {
        return dateOfBirth;
    }

    public void setDateOfBirth(Date pDateOfBirth) {
        dateOfBirth = pDateOfBirth;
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