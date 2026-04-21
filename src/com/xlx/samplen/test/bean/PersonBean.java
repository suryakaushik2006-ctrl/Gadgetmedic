package com.xlx.samplen.test.bean;

import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Time;
import java.sql.Timestamp;
import java.util.List;
import com.xlx.commonn.CommonAppConstants.Yes;
import com.xlx.commonn.CommonAppConstants.YesNo;
import com.xlx.commonn.IKeyValEnumInterface;

public class PersonBean {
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
    public enum FavColorList implements IKeyValEnumInterface<String>{
        Red("RED","Red"),Blue("BLUE","Blue"),Green("GREEN","Green"),Orange("ORANGE","Orange"),Black("BLACK","Black");
        
        private final String code;
        private final String desc;
        private FavColorList(String pCode, String pDesc) {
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
    public enum WorkingDayList implements IKeyValEnumInterface<String>{
        Sunday("0","Sunday"),Monday("1","Monday"),Tuesday("2","Tuesday"),Wednesday("3","Wednesday"),Thursday("4","Thursday"),Friday("5","Friday"),Saturday("6","Saturday");
        
        private final String code;
        private final String desc;
        private WorkingDayList(String pCode, String pDesc) {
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
    public enum LanguageList implements IKeyValEnumInterface<String>{
        Hindi("1","Hindi"),Gujarati("2","Gujarati"),Marathi("3","Marathi"),English("4","English");
        
        private final String code;
        private final String desc;
        private LanguageList(String pCode, String pDesc) {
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
    private String salutation;
    private String firstName;
    private String middleName;
    private String lastName;
    private String photo;
    private Gender gender;
    private YesNo selfEmployed;
    private Yes graduate;
    private Long age;
    private BigDecimal salary;
    private String remarks;
    private Date dateOfBirth;
    private Time bedTime;
    private Timestamp lastSeen;
    private String birthCity;
    private String locId;
    private String workLocId;
    private List<String> funLocIdList;
    private String mobile;
    private List<String> emailList;
    private List<Long> favNumberList;
    private List<Date> impDateList;
    private List<FavColorList> favColorList;
    private List<WorkingDayList> workingDayList;
    private List<LanguageList> languageList;
    private YesNo married;
    private String spouseName;
    private FavSport favSport;
    private String favSportCountry;
    private List<PersonHobbyBean> hobbyList;
    private Long recordCreator;
    private Timestamp recordCreateTime;
    private Long recordUpdator;
    private Timestamp recordUpdateTime;
    private Long recordVersion;
    private String name;

    public Long getId() {
        return id;
    }

    public void setId(Long pId) {
        id = pId;
    }

    public String getSalutation() {
        return salutation;
    }

    public void setSalutation(String pSalutation) {
        salutation = pSalutation;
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

    public String getPhoto() {
        return photo;
    }

    public void setPhoto(String pPhoto) {
        photo = pPhoto;
    }

    public Gender getGender() {
        return gender;
    }

    public void setGender(Gender pGender) {
        gender = pGender;
    }

    public YesNo getSelfEmployed() {
        return selfEmployed;
    }

    public void setSelfEmployed(YesNo pSelfEmployed) {
        selfEmployed = pSelfEmployed;
    }

    public Yes getGraduate() {
        return graduate;
    }

    public void setGraduate(Yes pGraduate) {
        graduate = pGraduate;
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

    public String getRemarks() {
        return remarks;
    }

    public void setRemarks(String pRemarks) {
        remarks = pRemarks;
    }

    public Date getDateOfBirth() {
        return dateOfBirth;
    }

    public void setDateOfBirth(Date pDateOfBirth) {
        dateOfBirth = pDateOfBirth;
    }

    public Time getBedTime() {
        return bedTime;
    }

    public void setBedTime(Time pBedTime) {
        bedTime = pBedTime;
    }

    public Timestamp getLastSeen() {
        return lastSeen;
    }

    public void setLastSeen(Timestamp pLastSeen) {
        lastSeen = pLastSeen;
    }

    public String getBirthCity() {
        return birthCity;
    }

    public void setBirthCity(String pBirthCity) {
        birthCity = pBirthCity;
    }

    public String getLocId() {
        return locId;
    }

    public void setLocId(String pLocId) {
        locId = pLocId;
    }

    public String getWorkLocId() {
        return workLocId;
    }

    public void setWorkLocId(String pWorkLocId) {
        workLocId = pWorkLocId;
    }

    public List<String> getFunLocIdList() {
        return funLocIdList;
    }

    public void setFunLocIdList(List<String> pFunLocIdList) {
        funLocIdList = pFunLocIdList;
    }

    public String getMobile() {
        return mobile;
    }

    public void setMobile(String pMobile) {
        mobile = pMobile;
    }

    public List<String> getEmailList() {
        return emailList;
    }

    public void setEmailList(List<String> pEmailList) {
        emailList = pEmailList;
    }

    public List<Long> getFavNumberList() {
        return favNumberList;
    }

    public void setFavNumberList(List<Long> pFavNumberList) {
        favNumberList = pFavNumberList;
    }

    public List<Date> getImpDateList() {
        return impDateList;
    }

    public void setImpDateList(List<Date> pImpDateList) {
        impDateList = pImpDateList;
    }

    public List<FavColorList> getFavColorList() {
        return favColorList;
    }

    public void setFavColorList(List<FavColorList> pFavColorList) {
        favColorList = pFavColorList;
    }

    public List<WorkingDayList> getWorkingDayList() {
        return workingDayList;
    }

    public void setWorkingDayList(List<WorkingDayList> pWorkingDayList) {
        workingDayList = pWorkingDayList;
    }

    public List<LanguageList> getLanguageList() {
        return languageList;
    }

    public void setLanguageList(List<LanguageList> pLanguageList) {
        languageList = pLanguageList;
    }

    public YesNo getMarried() {
        return married;
    }

    public void setMarried(YesNo pMarried) {
        married = pMarried;
    }

    public String getSpouseName() {
        return spouseName;
    }

    public void setSpouseName(String pSpouseName) {
        spouseName = pSpouseName;
    }

    public FavSport getFavSport() {
        return favSport;
    }

    public void setFavSport(FavSport pFavSport) {
        favSport = pFavSport;
    }

    public String getFavSportCountry() {
        return favSportCountry;
    }

    public void setFavSportCountry(String pFavSportCountry) {
        favSportCountry = pFavSportCountry;
    }

    public List<PersonHobbyBean> getHobbyList() {
        return hobbyList;
    }

    public void setHobbyList(List<PersonHobbyBean> pHobbyList) {
        hobbyList = pHobbyList;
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

    public String getName() {
        return name;
    }

    public void setName(String pName) {
        name = pName;
    }

}