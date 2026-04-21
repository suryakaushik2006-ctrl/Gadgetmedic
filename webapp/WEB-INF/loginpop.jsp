<%@page import="com.xlx.commonn.AuthenticationHandler"%>
<%@page import="org.apache.commons.lang.StringUtils"%>
<%@page import="com.xlx.commonn.bean.LoginBean"%>
<%@page import="com.xlx.commonn.BeanMetaFactory"%>
<%
boolean lChangePassword = request.getParameter("CHGPASS") != null;
String lTitle = lChangePassword?"Change Password":"Login";
String lPasswordLabel = lChangePassword?"Old Password":"Password";
%>
		<style>
		#contLogin .grp1, #contLogin .grp2, #contLogin .grp3 {
			padding-top: 10px;
			display: none;
		}
		#contLogin.grp1 .grp1, #contLogin.grp2 .grp2, #contLogin.grp3 .grp3 {
			display: block !important;
		}
		#contLogin {
			padding: 20px; 
			background-color: rgba(255, 255, 255, 0.85);
			border-radius: 3px;
		}
		#contLogin .form-group label {
			padding-bottom:0px;
			margin-bottom:-5px;
		}
		#contLogin input[type=text], #contLogin input[type=password] {
			background:transparent;
			border: 1px solid #ccc;
			color1: #0066a8;
		}
		#contLogin .btn-primary {
			background-color: #14202e;
			color: #ff7b1c;
			font-weight: bold;
			font-size: 18px;
		}
		#contLogin .btn-link {
			color: #14202e;
			font-size: 12px;
		}
		#contLogin .btn-default {
			background-color: transparent;
			color: #ff7b1c;
			font-weight: bold;
			font-size: 18px;
			border-color: #8c8c8c;
		}
		#contLogin #divTitle {
			color: #ff7b1c;
			font-size:22px;
		}
		#contLogin #divTitle div {
			color: #3c8dbc;
			font-size:16px;
		}
		</style>
        <div id="contLogin">
			<div class="row"><div class="col-xs-6"><img src="../images/logo.png" style="width:109px;height:50px"/></div><div class="col-xs-6" id=divTitle></div></div>
            <div id="frmMain" class="xform">
            	<!--  Login tab  -->
				<div class="grp1">
	                <div >
	                    <div class="form-group">
	                        <label class="label">Member Code:</label><input type="text" name="domain" id="domain" class="form-control" placeholder="Member Code"/>
	                    </div>
	                    <div class="form-group">
	                        <label class="label">Login ID:</label><input type="text" name="login" id="login" class="form-control" placeholder="Login ID"/>
	                    </div>
	                </div>
	                <div>  
	                	<button type="button" class="btn btn-primary btn-block" id=btnNext>CONTINUE</button>
	                	<div>
	                    	<div class="text-right" style="display:inline-block;float:right;"><input type="checkbox" id="remember_me"/> Remember me</div>
	                	</div>
	                </div>
	            </div>
	            
	            
            	<!--  Server verify tab  -->
				<div class="grp2">
	                <div >
	                    <div id="divVerify" class="form-group">
	                        
	                    </div>
		            </div>
	                <div>  
	                	<button type="button" class="btn btn-primary btn-block" id=btnVerify>Ok</button>
	                </div>
		        </div>
		        
		        
            	<!--  Password tab  -->
				<div class="grp3">
	                <div >
	                    <div id="divPassword" class="form-group hidden">
	                        <label class="label">Password:</label><input type="password" name="password" id="password" autocomplete="off" class="form-control" placeholder="<%=lPasswordLabel%>"/>
<%if (!lChangePassword) {%>
		                	<button type="button" class="btn btn-link pull-right" id=btnForgot>Forgot your password?</button>                                                        
<%}%>
	                    </div>          
						<div id="divChangePassword" class="hidden">
		                    <div class="form-group">
		                        <label class="label">New Password:</label><input type="password" name="newPassword1" id="newPassword1" autocomplete="off" class="form-control" placeholder="New Password"/>
		                    </div>          
		                    <div class="form-group">
		                        <label class="label">Re-enter Password:</label><input type="password" name="newPassword2" id="newPassword2" autocomplete="off" class="form-control" placeholder="Re-enter Password"/>
		                    </div>
	                   	</div>
	                   	
						<div id="divQuestion">
						</div>
	                    <div class="form-group hidden" id="divCaptcha">
	                    	<img src="data:image/gif;base64,R0lGODlhAQABAAD/ACwAAAAAAQABAAACADs=" id="imgCaptcha" /> <button type="button" class="btn btn-link" id="btnReload"><span class="fa fa-refresh"></span> Reload</button>
	                        <input type="text" name="captcha" id="captcha" class="form-control" placeholder="Enter the characters shown above"/>
	                    </div>
	                </div>
	                <div>  
	                	<button type="button" class="btn btn-primary btn-block" id="btnLogin"><%=lTitle%></button>
<%if (!lChangePassword) {%>
	                	<button type="button" class="btn btn-default btn-block" id="btnBack">Back</button>                                                        
<%}%>
	                </div>
                </div>

            </div>

        </div>

	<script src="../js/crypto.js"></script>
	<script src="../js/encryptionUtils.js"></script>
	
	<script type="text/javascript">
		var DISPLAYMODE_LOGIN = 1;
		var DISPLAYMODE_VERIFICATION = 2;
		var DISPLAYMODE_PASSWORD = 3;
		var crudLogin$ = null;
		var crudLogin = null, mainForm = null;
		var userDetail;// login context
		var fldDomain, fldLogin, fldCaptcha, fldPassword, fldNewPassword1, fldNewPassword2;
		var formMode;// form mode : NORMAL, FORGOTPASSWORD, FORGOT2FA
		function initializeLogin() {
			var lFormConfig = <%=BeanMetaFactory.getInstance().getBeanMeta(LoginBean.class).getJsonConfig()%>;
			var lConfig = {
					resource: "login",
					new: true,
					preSaveHandler: function(pData) {
						pData.encPassword = encodePassword(pData.password, userDetail);
						pData.encNewPassword1 = encryptString(pData.newPassword1);
						pData.encNewPassword2 = encryptString(pData.newPassword2);
						pData.password = "";
						pData.newPassword1 = "";
						pData.newPassword2 = "";
						pData.factor = 1;
						if (userDetail.questions) {
							pData.factor=2;
							appendAnswers(pData);
						}
						return pData;
					},
					postSaveHandler: function(pObj) {
						$('#btnLogin').prop('disabled',false);
		            	if (pObj.questions) {
		            		$.extend(userDetail,pObj);
		            		setDisplayMode(DISPLAYMODE_PASSWORD);
		            		return false;
		            	}
						if (pObj.status=='F') {
							if (pObj.captcha) {
								setCaptcha('N');
								userDetail.captcha = true;
							}
							alert(pObj.reason, "<%=lTitle%> Failed");
						} else {
		            		if ((pObj.reason != null) && (pObj.reason != '')) {
		            			alert(pObj.reason, "Login Message", function() {
				            		if (pObj.status=='P') {
				            			setChangePassword();
				            		}
		            			});
		            		}
							if (pObj.status=='S') {
								closeRemotePage();
								postLogin(pObj,<%=lChangePassword?"false":"true"%>);
								if (pObj.quesMissing) {
									var lMandatory = pObj.resourceGroup === "SECURITY";
									var lMessage = "You have not updated your security settings for 2 factor authentication.<br>";
									if (lMandatory) 
										lMessage += "Please note that 2 factor authentication is mandatory";
									else
										lMessage += "You can configure 2 factor authentication now";
									lMessage += "<br><br>Do you want to configure 2 factor authentication?";
									xconfirm(lMessage,"Security Settings",null,function(pYes){
										var lUrl = 'home'; 
										if (pYes) {
											lUrl += "?sec="+(lMandatory?2:1); 
										}
										else if (lMandatory) {
											alert("Login without 2 factor authentication not allowed.", null, function(){
												logout();
											})
											return;
										}
										location.href=lUrl;
									});
								}
								else
									location.href='home';
							}
						}
						return false;
					}
			};
			lConfig = $.extend(lConfig, lFormConfig);
			crudLogin$ = $('#contLogin').xcrudwrapper(lConfig);
			crudLogin = crudLogin$.data('xcrudwrapper');
			mainForm = crudLogin.options.mainForm;
			//crudLogin.options.btnSave$=$('#btnLogin');
			
			fldDomain = mainForm.getField('domain');
			fldLogin = mainForm.getField('login');
			fldCaptcha = mainForm.getField('captcha');
			fldPassword = mainForm.getField('password');
			fldNewPassword1 = mainForm.getField('newPassword1');
			fldNewPassword2 = mainForm.getField('newPassword2');

			fldDomain.options.label='Member Code';
			fldPassword.options.label='<%=lPasswordLabel%>';
			//code review Client DOM stored XSS mitigation
			var lDomain = htmlEscape(localStorage.getItem('domain'));
			var lLogin = htmlEscape(localStorage.getItem('login'));
			if ((lDomain != null) || (lLogin != null)) $('#remember_me').prop('checked', true);

			if (loginData && loginData.login) {
				lDomain=loginData.domain;
				lLogin=loginData.login;
			}
			fldDomain.setValue(lDomain);
			fldLogin.setValue(lLogin);

			$('#btnReload').on('click',function(pEvent) {
				setCaptcha('Y');
			});
			$('#btnLogin').on('click',function(pEvent) {
				if (formMode == <%=AuthenticationHandler.MODE_LOGIN%>) {
					$('#btnLogin').prop('disabled',true);
					if (!crudLogin.saveHandler()) {
						$('#btnLogin').prop('disabled',false);
					}
				} else {
					var lErrors = mainForm.check();
					if ((lErrors != null) && (lErrors.length > 0)) {
						crudLogin.showError();
						return;
					}
					var lData = mainForm.getValue();
					var lUrl;
					if (formMode==<%=AuthenticationHandler.MODE_FORGOTPASSWORD%>) {
						lData.password = null;
						appendAnswers(lData);
						lUrl = "forgotpassword";
					} else {
						lData.encPassword = encodePassword(lData.password, userDetail.salt);
						lData.password = "";
						lUrl = "forgot2fa";
					}

					$('#btnLogin').prop('disabled',true);
					$.ajax( {
			            url: lUrl,
			            type: "POST",
			            data:JSON.stringify(lData),
			            success: function( pObj, pStatus, pXhr) {
			            	closeRemotePage();
			            	alert(pObj.message);
			            	setDisplayMode(DISPLAYMODE_LOGIN);
			            },
			        	error: function(pXhr, pStatus, pError) {
			        		setCaptcha('Y');
			        		userDetail.captcha = true;
			        		errorHandler(pXhr, pStatus, pError);
			        	},
			        	complete: function() {
			        		$('#btnLogin').prop('disabled',false);
			        	}
			        });	
				}
			});
			$('#btnNext').on('click',function(pEvent) {				
				getUserDetails(<%=AuthenticationHandler.MODE_LOGIN%>);
			});
			
			$('#btnForgot').on('click',function(pEvent) {
				getUserDetails(<%=AuthenticationHandler.MODE_FORGOTPASSWORD%>);
			});
			$('#btnVerify').on('click',function(pEvent) {
				setDisplayMode(DISPLAYMODE_PASSWORD);
			});
			$('#btnBack').on('click',function(pEvent) {
				setDisplayMode(DISPLAYMODE_LOGIN);
			});
			setDisplayMode(DISPLAYMODE_LOGIN);
<%if (lChangePassword) {%>
			if ((fldDomain.getValue()!="") && (fldLogin.getValue()!=""))
				$('#btnNext').trigger('click');
<%}%>
		}
		function setDisplayMode(pMode) {
			$('#contLogin').removeClass('grp1 grp2 grp3');
			$('#contLogin').addClass('grp'+pMode);
			if (pMode==DISPLAYMODE_LOGIN) {
				userDetail={};
				$('#divTitle').html("<%=lChangePassword?"Change Password":"Log in<div>to your account</div>"%>");
				fieldMandatory([fldPassword,fldCaptcha,fldNewPassword1,fldNewPassword2], false);
				fldDomain.focus();
			} else if (pMode==DISPLAYMODE_VERIFICATION) {
				$('#divTitle').html("Server Verfication");
        		$('#btnVerify').focus();
            	var lSecurityTxt = "";
            	if (userDetail.secretText) lSecurityTxt += "<h4>Verification String:</h4><label>" + htmlEscape(userDetail.secretText) + "</label>";
            	if (userDetail.secretImage) lSecurityTxt += "<h4>Verification Image</h4><img class='img-responsive' src='upload/VERIFICATIONIMAGES/" + userDetail.secretImage + "' />";
        		$('.grp2 #divVerify').html(lSecurityTxt);
			} else if (pMode==DISPLAYMODE_PASSWORD) {
				$('#btnLogin').prop('disabled',false);
				var lTitle = fldDomain.getValue() + ' ' + fldLogin.getValue();
				$('#divTitle').text(lTitle);
				// questions div
        		var lHtml = '';
				if (userDetail.questions) {
<%if (!lChangePassword) {%>					
	        		if (formMode==<%=AuthenticationHandler.MODE_LOGIN%>)
        				lHtml+='<div class="form-group text-right"><button type="button" class="btn btn-link" onClick="javascript:getUserDetails(<%=AuthenticationHandler.MODE_FORGOT2FA%>)">Forgot 2FA?</button></div>';                                                        
<%}%>
        			$.each(userDetail.questions, function(pIndex, pValue){
	        			lHtml+='<div class="form-group"><label class="text-left">'+htmlEscape(pValue.question)+'</label></div>';
	        			lHtml+='<div class="form-group"><input type="text" id="securityAnswer'+pIndex+'" class="form-control" placeholder="Answer"></div>';
	        		});
        			lHtml+='<div class="form-group text-right"><button type="button" class="btn btn-link" onClick="javascript:getUserDetails(<%=AuthenticationHandler.MODE_GET2FA%>)">Resend</button></div>';                                                        
				}
        		$('#divQuestion').html(lHtml);
        		$('#divQuestion').removeClass('hidden');
        		$('#divQuestion #securityAnswer0').focus();
            	// login btn label
				if (formMode==<%=AuthenticationHandler.MODE_LOGIN%>) {
            		$('#btnLogin').html('<%=lTitle%>');
            	} else if (formMode==<%=AuthenticationHandler.MODE_FORGOTPASSWORD%>) {
            		$('#btnLogin').html('Recover Password')
            	} else if (formMode==<%=AuthenticationHandler.MODE_FORGOT2FA%>) {
            		$('#btnLogin').html('Clear 2FA Settings');
            	}
				// password fld
				fieldMandatory(fldPassword, (formMode==<%=AuthenticationHandler.MODE_LOGIN%>) 
						|| (formMode==<%=AuthenticationHandler.MODE_FORGOT2FA%>));
				if ((userDetail.questions==null) && (formMode==<%=AuthenticationHandler.MODE_LOGIN%>)) {
					$('#divPassword').removeClass('hidden');
					fldPassword.setValue("");
					fldNewPassword1.setValue(null);
					fldNewPassword2.setValue(null);
					fldPassword.focus();
				} else {
					$('#divPassword').addClass('hidden');
					$('#divChangePassword').addClass('hidden');
				}
				// captcha
				if (userDetail.captcha)
            		setCaptcha('N');
            	else {
            		fieldMandatory(fldCaptcha, false);
            		$('#divCaptcha').addClass('hidden');
            	}
			}
		}
		function fieldMandatory(pFld,pFlag) {
			if (pFld) {
				if ($.isArray(pFld)) {
					$.each(pFld,function(pIndex, pValue){
						pValue.options.notNull = pFlag;
						pValue.options.notBlank = pFlag;
					});
				} else {
					pFld.options.notNull = pFlag;
					pFld.options.notBlank = pFlag;
				}
			}
		}
		function getUserDetails(pMode) {
			if (pMode == <%=AuthenticationHandler.MODE_LOGIN%>) {
				fieldMandatory([fldPassword,fldCaptcha,fldNewPassword1,fldNewPassword2], false);
				var lErrors = mainForm.check();
				if ((lErrors != null) && (lErrors.length > 0)) {
					crudLogin.showError();
					return;
				}
			}
			var lDomain = fldDomain.getValue().toUpperCase();
			var lLogin = fldLogin.getValue().toUpperCase();
			
			if ($('#remember_me').is(':checked')) {
				localStorage.setItem('domain',lDomain);
				localStorage.setItem('login',lLogin);
			} else {
				localStorage.removeItem('domain');
				localStorage.removeItem('login');
			}
			var lData = {domain:lDomain,login:lLogin,mode:pMode};
			var lUrl = "login/userdetails";
			if ((pMode == <%=AuthenticationHandler.MODE_FORGOTPASSWORD%>) && fldCaptcha.getValue())
				lData.captcha = fldCaptcha.getValue();
			$.ajax( {
	            url: lUrl,
	            type: "POST",
	            data: JSON.stringify(lData),
	            success: function( pObj, pStatus, pXhr) {
	            	userDetail=pObj;
	            	if (pMode != <%=AuthenticationHandler.MODE_GET2FA%>)
	            		formMode = pMode;
	            	else {
	            		alert("OTP resent successfully.");
<%if (lChangePassword) {%>
	            		return;
<%}%>
	            	}
<%if (lChangePassword) {%>
					setDisplayMode(DISPLAYMODE_PASSWORD);
         		    setChangePassword();
<%} else {%>
         		    $('#divChangePassword').addClass('hidden');
         		    setDisplayMode(((userDetail.secretText||userDetail.secretImage)&&(formMode==<%=AuthenticationHandler.MODE_LOGIN%>))
         		    	?DISPLAYMODE_VERIFICATION:DISPLAYMODE_PASSWORD);
<%}%>
	            },
	        	error: function( pXhr, pStatus, pError ) {
	        		if (userDetail.captcha)
	        			setCaptcha('Y');
	        		errorHandler(pXhr,pStatus,pError)
	        	}
	        });	
		}
		function appendAnswers(pData) {
			pData.securityAnswers=[];
			var lValid = true;
			if (userDetail.questions != null) {
				$.each(userDetail.questions,function(pIndex,pValue){
					var lField$ = $('#securityAnswer'+pIndex);
					var lAnswer = lField$.val();
					if (lAnswer == '') {
						alert("Please enter answer to the question.",null, function(){lField$.focus()});
						lValid = false;
						return false;
					}
					pData.securityAnswers.push(lAnswer);
				})
			}
			return lValid;
		}
		function encodePassword(pPassword, pUserDetail) {
			if (pUserDetail && pUserDetail.passHash) {
				if (pUserDetail.salt)
					return hashString(hashString(pPassword,pUserDetail.passHash)+pUserDetail.salt, pUserDetail.passHash);
				else
					return hashString(pPassword, pUserDetail.passHash);
			} else if (pUserDetail && pUserDetail.rsa) {
				var lPassword = pPassword;
				if (pUserDetail.salt)
					lPassword += pUserDetail.salt;
				return encryptString(lPassword, pUserDetail.rsaPubMod, pUserDetail.rsaPubExp);
			}
			else
				return pPassword;
		}
		function setChangePassword() {
			$('#divQuestion').addClass('hidden');
			$('#divChangePassword').removeClass('hidden');
			fieldMandatory([fldNewPassword1, fldNewPassword2], true);
			$('#btnLogin').html('Change Password');
			fldNewPassword1.focus();
		}
		function setCaptcha(pForce) {
			var lImgPath = "captcha/"+pForce+"?"+((new Date()).getTime());
			var lImg$ = $("#imgCaptcha");
			lImg$.one('error',function(){
				lImg$.off('error');
				lImg$.attr('src','data:image/gif;base64,R0lGODlhAQABAAD/ACwAAAAAAQABAAACADs=');
				alert("Unable to load captcha. Please contact system administrator.");
			});
			lImg$.attr('src',lImgPath);
			fldCaptcha.setValue(null);
			fieldMandatory(fldCaptcha, true);
			$('#divCaptcha').removeClass('hidden');
		}
		initializeLogin();
	</script>		
