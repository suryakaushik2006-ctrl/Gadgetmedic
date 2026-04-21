package com.xlx.samplen;

import com.xlx.commonn.IKeyValEnumInterface;

public class AppConstants {
    public static final String DOMAIN_PLATFORM = "TEST";
    public static final String REGISTRY_DEFAULTPASSWORD = "server.login.defaultpassword";
    public static final String REGISTRY_ALLOWLOCATIONDELETE = "server.appconfig.allowlocationdelete";
    
    public enum EducationStatus implements IKeyValEnumInterface<String>{
    	Graduate("G","Graduate"),PostGraduate("I","PostGraduate");
        
        private final String code;
        private final String desc;
        private EducationStatus(String pCode, String pDesc) {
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
    
}