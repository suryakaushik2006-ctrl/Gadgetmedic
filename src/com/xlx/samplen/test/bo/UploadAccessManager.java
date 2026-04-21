package com.xlx.samplen.test.bo;

import com.xlx.commonn.bo.FileUploaderFactory.UploadSettingBean;
import com.xlx.commonn.bo.IUploadAccessManager;
import com.xlx.commonn.user.bean.IAppUserBean;

public class UploadAccessManager implements IUploadAccessManager {

	@Override
	public boolean hasAccess(UploadSettingBean pUploadSettingBean, String pFileName, IAppUserBean pLoggedInUserBean)
			throws Exception {
		return true;
	}

}
