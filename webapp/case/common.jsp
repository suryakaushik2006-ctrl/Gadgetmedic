<%@page import="org.apache.commons.lang.StringUtils"%>
<%@page import="java.util.List,java.io.FilenameFilter, java.util.ArrayList, java.io.File,java.util.HashMap,java.sql.Connection,java.sql.DriverManager, java.io.FileWriter,java.sql.Statement, com.xlx.commonn.bean.BeanFieldMeta.FieldType,java.util.ArrayList,java.util.Map,com.xlx.commonn.IKeyValEnumInterface,com.xlx.commonn.bean.BeanFieldMeta.DataSetType,java.io.File, com.xlx.common.utilities.CommonUtilities,com.xlx.common.utilities.DBHelper, com.xlx.commonn.bean.BeanFieldMeta.DataType, com.xlx.commonn.bean.BeanFieldMeta, com.xlx.commonn.bean.BeanMeta"%><%!// helper functions
String CASECONFIG = "CaseConfig";
String APPFOLDER = "AppFolder";
String CONFIGFOLDER = "ConfigFolder";
String JAVAFOLDER = "JavaFolder";
String JSPFOLDER = "JspFolder";
String SEARCHFORMMODAL = "SearchFormModal";
String MAINLISTTEMPLATE = "MainListTemplate";
String MAINFORMMODAL = "MainFormModal";
String MAINFORMINLINE = "MainFormInline";
String CHILDFORMMODAL = "ChildFormModal";
String CHILDLISTTEMPLATE = "ChildListTemplate";
String CHILDFORMINLINE = "ChildFormInline";

String getProperty(ServletContext pApplication, String pProperty) {
	HashMap<String, String> lConfig = (HashMap<String,String>)pApplication.getAttribute(CASECONFIG);
    return lConfig==null?null:lConfig.get(pProperty);
}
String getAppFolder(ServletContext pApplication) {
    String lAppFolder = getProperty(pApplication, APPFOLDER);
    if (lAppFolder == null) {
        lAppFolder = pApplication.getRealPath("..");
    }
    return lAppFolder;
}
String getConfigFolder(ServletContext pApplication) {
    String lValue = getProperty(pApplication, CONFIGFOLDER);
    if (lValue == null) {
        String lAppFolder = getAppFolder(pApplication);
        if (lAppFolder == null)
            return null;
		lValue = lAppFolder + File.separator + "config" + File.separator;
    }
    return lValue;
}
String getJavaFolder(ServletContext pApplication, boolean pTemp) {
    String lValue = getProperty(pApplication, JAVAFOLDER);
    if (lValue == null) {
        String lAppFolder = getAppFolder(pApplication);
        if (lAppFolder == null)
            return null;
		lValue = lAppFolder + (pTemp?File.separator+"temp":"") + File.separator + "src" + File.separator;
    }
    return lValue;
}
String getJspFolder(ServletContext pApplication, boolean pTemp) {
    String lValue = getProperty(pApplication, JSPFOLDER);
    if (lValue == null) {
        String lAppFolder = getAppFolder(pApplication);
        if (lAppFolder == null)
            return null;
		lValue = lAppFolder + (pTemp?File.separator+"temp":"") + File.separator + "webapp" + File.separator + "WEB-INF" + File.separator;
    }
    return lValue;
}
void appendFiles(File pFolder, ArrayList<File> pList) {
    File[] lList = pFolder.listFiles(new FilenameFilter() {
		@Override
		public boolean accept(File pCurrent, String pName) {
		    return new File(pCurrent,pName).isDirectory() || pName.endsWith(".json");
		}
    });
    for (File lFile : lList) {
		if (lFile.isDirectory())
		    appendFiles(lFile, pList);
		else
		    pList.add(lFile);
    }
}
boolean isSearchFormModal(ServletContext pApplication) {
    return "Y".equalsIgnoreCase(getProperty(pApplication, SEARCHFORMMODAL));
}
boolean isMainListTemplate(ServletContext pApplication) {
    return "Y".equalsIgnoreCase(getProperty(pApplication, MAINLISTTEMPLATE));
}
boolean isMainFormModal(ServletContext pApplication) {
    return "Y".equalsIgnoreCase(getProperty(pApplication, MAINFORMMODAL));
}
boolean isMainFormInline(ServletContext pApplication) {
    return "Y".equalsIgnoreCase(getProperty(pApplication, MAINFORMINLINE));
}
boolean isChildFormModal(ServletContext pApplication) {
    return "Y".equalsIgnoreCase(getProperty(pApplication, CHILDFORMMODAL));
}
boolean isChildListTemplate(ServletContext pApplication) {
    return "Y".equalsIgnoreCase(getProperty(pApplication, CHILDLISTTEMPLATE));
}
boolean isChildFormInline(ServletContext pApplication) {
    return "Y".equalsIgnoreCase(getProperty(pApplication, CHILDFORMINLINE));
}


BeanMeta getBeanMeta(ServletContext pApplication, String pConfig) throws Exception {
    String lConfigPath = getConfigFolder(pApplication) + pConfig;
    Class lClass = null;
    return new BeanMeta(lClass, lConfigPath, null);
}
String[] getPackageClassName(String pConfig) {
    String[] lParts = CommonUtilities.splitString(pConfig, "/");
    String lClassName = lParts[lParts.length-1];
    int lLimit = lParts.length - 1;
    StringBuilder lBuilder = new StringBuilder();
    if (lParts[lParts.length-2].equals("bean")) lLimit -= 1;
    for (int lPtr=0;lPtr<lLimit;lPtr++) {
		if (lPtr > 0) lBuilder.append(".");
		lBuilder.append(lParts[lPtr]);
    }
    if (lClassName.endsWith(".json"))
		lClassName = lClassName.substring(0, lClassName.length()-5);
    if (lClassName.endsWith("Bean"))
		lClassName = lClassName.substring(0, lClassName.length()-4);
    return new String[]{lBuilder.toString(), lClassName};
}
FieldDetailBean getJavaDataTypeDetails(BeanFieldMeta pBeanFieldMeta,Map<String, String> pImportList,Map<String, String> pEnumList,ArrayList<String[]> pStaticFields) {
    String lDataType = null;
    switch (pBeanFieldMeta.getDataType()) {
    case STRING:
        lDataType = "String";
        break;
    case INTEGER:
        lDataType = "Long";
        break;
    case DECIMAL:
        lDataType = "BigDecimal";
        if (pImportList != null) pImportList.put("java.math.BigDecimal",null);
        break;
    case DATE:
        lDataType = "Date";
        if (pImportList != null) pImportList.put("java.sql.Date",null);
        break;
    case DATETIME:
        lDataType = "Timestamp";
        if (pImportList != null) pImportList.put("java.sql.Timestamp",null);
        break;
    case TIME:
        lDataType = "Time";
        if (pImportList != null) pImportList.put("java.sql.Time",null);
        break;
    case BOOLEAN:
        lDataType = "Boolean";
        break;
    case OBJECT:
		int lPos = pBeanFieldMeta.getObjectClassName().lastIndexOf('.');
		lDataType = pBeanFieldMeta.getObjectClassName().substring(lPos + 1);
		if (pEnumList != null) pEnumList.put(pBeanFieldMeta.getObjectClassName(),null);
		break;
    }
    if (pBeanFieldMeta.getDataSetType() == DataSetType.ENUM) {
        String[] lParts = CommonUtilities.splitString(pBeanFieldMeta.getDataSetResourceUrl(), ".");
        lDataType = lParts[lParts.length - 1];
        if (pEnumList != null) pEnumList.put(pBeanFieldMeta.getDataSetResourceUrl(), null);
    } else if (pBeanFieldMeta.getDataSetType() == DataSetType.STATIC) {
        String lEnumName = initCaps(pBeanFieldMeta.getName());
        StringBuilder lBuilder = new StringBuilder();
		if (pBeanFieldMeta.getDataSetKeyValueList() != null) {
			for (IKeyValEnumInterface lKeyVal : pBeanFieldMeta.getDataSetKeyValueList()) {
				lBuilder.append(CommonUtilities.replace(lKeyVal.toString()," ","_")).append("(");
				if (pBeanFieldMeta.getDataType() == BeanFieldMeta.DataType.STRING)
					lBuilder.append("\"").append(lKeyVal.getCode()).append("\"");
				else
					lBuilder.append(lDataType).append(".valueOf(").append(lKeyVal.getCode()).append(")");
				lBuilder.append(",\"").append(lKeyVal.toString()).append("\"),");
			}
		} else if (pBeanFieldMeta.getDataSetValueList() != null) {
			for (Object lObject : pBeanFieldMeta.getDataSetValueList()) {
				lBuilder.append(CommonUtilities.replace(lObject.toString()," ","_")).append("(");
				lBuilder.append("\"").append(lObject.toString()).append("\"");
				lBuilder.append(",\"").append(lObject.toString()).append("\"");
				lBuilder.append("),");
			}
		}
        if (lBuilder.length() > 0)
            lBuilder.setLength(lBuilder.length() - 1);
        if (pStaticFields != null) pStaticFields.add(new String[]{lEnumName, lDataType, lBuilder.toString()});
        lDataType = lEnumName;
        if (pEnumList != null) pEnumList.put("com.xlx.commonn.IKeyValEnumInterface",null);
    }
    if (pBeanFieldMeta.isAllowMultiple()) {
	if (pImportList != null) pImportList.put("java.util.List",null);
		lDataType = "List<" + lDataType + ">";
    }
    return new FieldDetailBean(pBeanFieldMeta.getName(), lDataType, initCaps(pBeanFieldMeta.getName()));    
}
boolean isListField(BeanFieldMeta pBeanFieldMeta) {
    return !(pBeanFieldMeta.isNonJson() 
	    || pBeanFieldMeta.isAllowMultiple() 
	    || (pBeanFieldMeta.getFieldType() == FieldType.RECORDVERSION) 
	    || (pBeanFieldMeta.getDataType() == DataType.OBJECT));  
}
String initCaps(String pString) {
    if ((pString == null) || (pString.length() == 0)) return pString;
    int lLen = pString.length();
    return pString.substring(0, 1).toUpperCase() + pString.substring(1);
}
String initLower(String pString) {
    if ((pString == null) || (pString.length() == 0)) return pString;
    int lLen = pString.length();
    return pString.substring(0, 1).toLowerCase() + pString.substring(1);
}
ArrayList<BeanFieldMeta> getReferenceFields(List<BeanFieldMeta> pSlaveFields, List<BeanFieldMeta> pMasterKeyFields) {
    ArrayList<BeanFieldMeta> lReferenceFields = new ArrayList<BeanFieldMeta>();
    for (BeanFieldMeta lKeyFieldMeta : pMasterKeyFields) {
		for (BeanFieldMeta lSlaveField : pSlaveFields) {
		    if (lKeyFieldMeta.getDbName().equalsIgnoreCase(lSlaveField.getName())) {
				lReferenceFields.add(lSlaveField);
				break;
		    }
		}
    }
    if (lReferenceFields.size() != pMasterKeyFields.size()) return null;
    return lReferenceFields;
}
String getDataTable(BeanMeta pBeanMeta, int pScrollY, int pIndent, String pParent) {
    StringBuilder lBuilder = new StringBuilder();
    List<BeanFieldMeta> lFieldList = pBeanMeta.getDatabaseFields(BeanMeta.FIELDGROUP_LIST);
    if (lFieldList == null) lFieldList = pBeanMeta.getDatabaseFieldList();
    int lColCount = 0;
    for (BeanFieldMeta lBeanFieldMeta : lFieldList) {
        if (isListField(lBeanFieldMeta) && !lBeanFieldMeta.isAutoNum()) lColCount++;
    }
    String lTableId = "tblData";
    if (pParent != null) lTableId = pParent + "-" + lTableId;
    lBuilder.append(getIndent(pIndent)).append("<table class=\"table table-bordered table-condensed\" id=\"").append(lTableId).append("\" width=\"").append(lColCount*100).append("px\" data-scroll-y=\"").append(pScrollY).append("px\">");
    lBuilder.append(getIndent(pIndent+1)).append("<thead><tr>");
    for (BeanFieldMeta lBeanFieldMeta : lFieldList) {
        if (isListField(lBeanFieldMeta) || ((lBeanFieldMeta.getFieldType() == FieldType.RECORDVERSION)) && (pParent != null)) {
		    lBuilder.append(getIndent(pIndent+2)).append("<th ");
		    if (lBeanFieldMeta.isAutoNum() || (lBeanFieldMeta.getFieldType() == FieldType.RECORDVERSION))
		        lBuilder.append("data-visible=\"false\"");
		    else
		        lBuilder.append("data-width=\"100px\"");
		    lBuilder.append(" data-name=\"").append(lBeanFieldMeta.getName()).append("\"");
		    if (pParent != null)
		    	lBuilder.append(" data-data=\"").append(lBeanFieldMeta.getName()).append("\"");
		    lBuilder.append(">").append(lBeanFieldMeta.getLabel()).append("</th>");
        }
    }
    lBuilder.append(getIndent(pIndent+1)).append("</tr></thead>");
    lBuilder.append(getIndent(pIndent)).append("</table>");
    return lBuilder.toString();
}
String getTemplateTable(BeanMeta pBeanMeta, int pIndent, String pParent) {
    StringBuilder lBuilder = new StringBuilder();
    List<BeanFieldMeta> lFieldList = pBeanMeta.getDatabaseFields(BeanMeta.FIELDGROUP_LIST);
    if (lFieldList == null) lFieldList = pBeanMeta.getDatabaseFieldList();
    int lColCount = 0;
    for (BeanFieldMeta lBeanFieldMeta : lFieldList) {
        if (isListField(lBeanFieldMeta) && !lBeanFieldMeta.isAutoNum()) lColCount++;
    }
    lBuilder.append(getIndent(pIndent)).append("<table class=\"table table-bordered table-condensed\" width=\"").append((lColCount+1)*100).append("px\">");
    lBuilder.append(getIndent(pIndent+1)).append("<thead><tr>");
    for (BeanFieldMeta lBeanFieldMeta : lFieldList) {
    	if (isListField(lBeanFieldMeta) && !lBeanFieldMeta.isAutoNum()) {
		    lBuilder.append(getIndent(pIndent+2)).append("<th style=\"width:100px\"  data-name=\"").append(lBeanFieldMeta.getName()).append("\">");
		    lBuilder.append(lBeanFieldMeta.getLabel()).append("</th>");
        }
    }
    lBuilder.append("<th style=\"width:100px\"> </th>");
    lBuilder.append(getIndent(pIndent+1)).append("</tr></thead>");
    lBuilder.append(getIndent(pIndent)).append("<tbody id=\"elemTable\"></tbody>");
    lBuilder.append(getIndent(pIndent)).append("<tfoot><tr>");
    lBuilder.append(getIndent(pIndent+1)).append("<td colspan=\"").append(lColCount).append("\"> </td>");
    lBuilder.append(getIndent(pIndent+1)).append("<td><button type=\"button\" class=\"btn btn-info btn-xs form-action-handler nonView\" data-action=\"new\"><span class=\"fa fa-plus\"></span> New</button></td>");
    lBuilder.append(getIndent(pIndent)).append("</tr></tfoot>");
    lBuilder.append(getIndent(pIndent)).append("</table>");
    return lBuilder.toString();
}
String getTemplateTableColumnConfig(BeanMeta pBeanMeta) {
	List<String> lConfigList = new ArrayList<String>();
    StringBuilder lBuilder = new StringBuilder();
    List<BeanFieldMeta> lFieldList = pBeanMeta.getDatabaseFields(BeanMeta.FIELDGROUP_LIST);
    if (lFieldList == null) lFieldList = pBeanMeta.getDatabaseFieldList();
    for (BeanFieldMeta lBeanFieldMeta : lFieldList) {
    	if (isListField(lBeanFieldMeta) && !lBeanFieldMeta.isAutoNum()) {
    		lConfigList.add("{name:\"" + lBeanFieldMeta.getName() + "\"}");
        }
    }
    return StringUtils.join(lConfigList, ",");
}
String getHandlebarTemplate(BeanMeta pBeanMeta, int pIndent, String pName, String pParent, boolean pShowView) {
    StringBuilder lBuilder = new StringBuilder();
    List<BeanFieldMeta> lFieldList = pBeanMeta.getDatabaseFields(BeanMeta.FIELDGROUP_LIST);
    if (lFieldList == null) lFieldList = pBeanMeta.getDatabaseFieldList();
    lBuilder.append(getIndent(1)).append("<script id=\"tpl" + pName + "\" type=\"text/x-handlebars-template\">");
    lBuilder.append("{{#each this}}");
    lBuilder.append(getIndent(pIndent)).append("<tr class=\"tpl-row\">");
    for (BeanFieldMeta lBeanFieldMeta : lFieldList) {
    	if (isListField(lBeanFieldMeta) && !lBeanFieldMeta.isAutoNum()) {
    		String lFieldName = "{{" + lBeanFieldMeta.getName() + "}}";
    		if (lBeanFieldMeta.getDataType() == DataType.DECIMAL)
    			lFieldName = "{{#formatDec}}" + lFieldName + "{{/formatDec}}";
       		else if (lBeanFieldMeta.getDataType() == DataType.DATE)
           		lFieldName = "{{#formatDate}}" + lFieldName + "{{/formatDate}}";
      		else if (lBeanFieldMeta.getDataType() == DataType.TIME)
          		lFieldName = "{{#formatTime}}" + lFieldName + "{{/formatTime}}";
      		else if (lBeanFieldMeta.getDataType() == DataType.DATETIME)
          		lFieldName = "{{#formatDateTime}}" + lFieldName + "{{/formatDateTime}}";
		    lBuilder.append(getIndent(pIndent+1)).append("<td>").append(lFieldName).append("</td>");
        }
    }
    lFieldList = pBeanMeta.getPrimaryList();
    List<String> lPrimaryFields = new ArrayList<String>();
    for (BeanFieldMeta lBeanFieldMeta : lFieldList) {
    	lPrimaryFields.add("{{" + lBeanFieldMeta.getName() + "}}");
    }
    String lPrimaryKeyNames = StringUtils.join(lPrimaryFields, ",");
    lBuilder.append(getIndent(pIndent+1)).append("<td><div class=\"btn-group\">");
    lBuilder.append(getIndent(pIndent+2)).append("<button type=\"button\" class=\"btn btn-info btn-xs form-action-handler nonView\" data-action=\"modify\" data-selected='[\"").append(lPrimaryKeyNames).append("\"]' data-selected-idx='{{@index}}'><span class=\"fa fa-pencil\"></span> Modify</button>");
    lBuilder.append(getIndent(pIndent+2)).append("<button type=\"button\" class=\"btn btn-danger btn-xs form-action-handler nonView\" data-action=\"remove\" data-selected='[[\"").append(lPrimaryKeyNames).append("\"]]' data-selected-idx='{{@index}}'><span class=\"fa fa-minus\"></span> Remove</button>");
    if (pShowView)
    	lBuilder.append(getIndent(pIndent+2)).append("<button type=\"button\" class=\"btn btn-default btn-xs form-action-handler\" data-action=\"view\" data-selected='[[\"").append(lPrimaryKeyNames).append("\"]]' data-selected-idx='{{@index}}'><span class=\"fa fa-eye\"></span> View</button>");
    lBuilder.append(getIndent(pIndent)).append("</div></td></tr>");
    lBuilder.append("{{/each}}");
    lBuilder.append(getIndent(1)).append("</script>");
    return lBuilder.toString();
}
String getEntryForm(ServletContext pApplication, BeanMeta pBeanMeta, int pLabelWidth, int pFieldWidth, int pIndent, String pFieldGroup, boolean pMainForm, String pParent) {
    StringBuilder lBuilder = new StringBuilder();
    boolean lIsModal = pParent==null?isMainFormModal(pApplication):isChildFormModal(pApplication);
    if (lIsModal)
        lBuilder.append(getIndent(pIndent)).append("<div class=\"modal fade\" tabindex=-1><div class=\"modal-dialog modal-xl\"><div class=\"modal-content\"><div class=\"modal-body\"><div class=\"container\">");
    lBuilder.append(getIndent(pIndent + 1)).append("<div id=\"").append(pParent!=null?pParent+"-":"").append("-frmMain\"");
    if (!lIsModal) lBuilder.append(" style=\"display:none\"");
    lBuilder.append(" class=\"xform\">");
    lBuilder.append(getIndent(pIndent + 2)).append("<!-- <header>").append(pBeanMeta.getName()).append("</header> -->");
    return lBuilder.toString();
}
String getForm(ServletContext pApplication, BeanMeta pBeanMeta, int pLabelWidth, int pFieldWidth, int pIndent, String pFieldGroup, 
        boolean pMainForm, String pParent, String pFieldSetId) throws Exception {
    StringBuilder lBuilder = new StringBuilder();
    int lPtr=0;
    List<BeanFieldMeta> lFieldList = null;
    if (pFieldGroup != null) lFieldList = pBeanMeta.getDatabaseFields(pFieldGroup);
    if (lFieldList == null) lFieldList = pBeanMeta.getJsonFieldList();
    lBuilder.append(getIndent(pIndent)).append("<fieldset");
    if (pFieldSetId != null)
        lBuilder.append(" id=\"").append(pFieldSetId).append("\"");
    lBuilder.append(">");
    for (BeanFieldMeta lBeanFieldMeta : lFieldList) {
    	if (lBeanFieldMeta.getDataType() == DataType.OBJECT) continue;
    	if (lBeanFieldMeta.isNonJson()) continue;
    	if (lBeanFieldMeta.isAutoNum()) continue;
    	if (lBeanFieldMeta.getFieldType() == FieldType.RECORDVERSION) continue;
    	String lFieldId = lBeanFieldMeta.getName();
    	if (pParent != null) lFieldId = pParent + "-" + lFieldId;
    	if (lPtr == 0) {
    	    lBuilder.append(getIndent(pIndent+1)).append("<div class=\"row\">");
    	}
    	lBuilder.append(getIndent(pIndent+2)).append("<div class=\"col-sm-").append(pLabelWidth).append("\"><section><label for=\"");
    	lBuilder.append(lFieldId).append("\" class=\"label\">").append(lBeanFieldMeta.getLabel()).append(":</label></section></div>");
    	lBuilder.append(getIndent(pIndent+2)).append("<div class=\"col-sm-").append(pFieldWidth).append("\">");
    	appendField(lBuilder, lBeanFieldMeta, lFieldId, pIndent+3);
        if (pMainForm)
        	lBuilder.append(getIndent(pIndent+3)).append("<section class=\"view\"></section>");
    	lBuilder.append(getIndent(pIndent+2)).append("</div>");
    	lPtr += pLabelWidth + pFieldWidth;
    	if (lPtr >= 12) {
    	    lBuilder.append(getIndent(pIndent+1)).append("</div>");
    	    lPtr = 0;
    	}
    }
    if ((lPtr > 0) && (lBuilder.length() > 0))
        lBuilder.append(getIndent(pIndent+1)).append("</div>");
    lBuilder.append(getIndent(pIndent)).append("</fieldset>");
    // object fields
	for (BeanFieldMeta lBeanFieldMeta : lFieldList) {
		if (lBeanFieldMeta.getDataType() != DataType.OBJECT) continue;
		if (lBeanFieldMeta.isNonJson()) continue;
		ObjectFieldDetailBean lObjectFieldDetailBean = new ObjectFieldDetailBean(pApplication, pBeanMeta, lBeanFieldMeta);
		if (!lBeanFieldMeta.isAllowMultiple()) {
		    // display form for the 1:1 entity
			lBuilder.append(getForm(pApplication, lObjectFieldDetailBean.otherBeanMeta, pLabelWidth, pFieldWidth, pIndent, pFieldGroup, pMainForm, lBeanFieldMeta.getName(), lBeanFieldMeta.getName()));
		} else if (pMainForm) {
		    // not for filter forms
		    // child rows. hence display a grid with add/modify/remove buttons and then a form
		    lBuilder.append(getIndent(pIndent)).append("<fieldset id=\"").append(lBeanFieldMeta.getName()).append("\"");
			if (isChildFormInline(pApplication))
				lBuilder.append(" data-inline-form=\"true\"");
		    lBuilder.append(">");
		     
		    lBuilder.append(getIndent(pIndent+1)).append("<div ").append(isChildListTemplate(pApplication)?"":"style=\"display:none\"");
		    lBuilder.append(" id=\"").append(lBeanFieldMeta.getName()).append("-frmSearch\">");
		    lBuilder.append(getIndent(pIndent+2)).append("<div class=\"row\">");
		    lBuilder.append(getIndent(pIndent+3)).append("<div class=\"col-sm-12\">");
		    lBuilder.append(getIndent(pIndent+4)).append("<div class=\"btn-group nonView\">");
		    lBuilder.append(getIndent(pIndent+5)).append("<button class=\"btn btn-default\" id=\"").append(lBeanFieldMeta.getName()).append("-btnNew\"><span class=\"fa fa-plus\"></span></button>");
		    lBuilder.append(getIndent(pIndent+5)).append("<button class=\"btn btn-default\" id=\"").append(lBeanFieldMeta.getName()).append("-btnModify\"><span class=\"fa fa-pencil\"></span></button>");
		    lBuilder.append(getIndent(pIndent+5)).append("<button class=\"btn btn-default\" id=\"").append(lBeanFieldMeta.getName()).append("-btnRemove\"><span class=\"fa fa-minus\"></span></button>");
		    lBuilder.append(getIndent(pIndent+4)).append("</div>");
		    lBuilder.append(getIndent(pIndent+3)).append("</div>");
		    lBuilder.append(getIndent(pIndent+2)).append("</div>");
		    lBuilder.append(getIndent(pIndent+2)).append("<div class=\"row\">");
		    lBuilder.append(getIndent(pIndent+3)).append("<div class=\"col-sm-12\">");
			if (isChildListTemplate(pApplication)) {
				lBuilder.append(getIndent(pIndent+4)).append("<div id=\"").append(lBeanFieldMeta.getName()).append("-divTemplateTableData\" data-template-id=\"tpl").append(initCaps(lBeanFieldMeta.getName())).append("\"><div>");
				lBuilder.append(getTemplateTable(lObjectFieldDetailBean.otherBeanMeta, pIndent+5, lBeanFieldMeta.getName()));
				lBuilder.append(getIndent(pIndent+4)).append("</div></div>");
			} else {
		    	lBuilder.append(getIndent(pIndent+4)).append(getDataTable(lObjectFieldDetailBean.otherBeanMeta, 120, 7, lBeanFieldMeta.getName()));
			}
		    lBuilder.append(getIndent(pIndent+3)).append("</div>");
		    lBuilder.append(getIndent(pIndent+2)).append("</div>");
		    lBuilder.append(getIndent(pIndent+1)).append("</div>");
		    
		    if (isChildFormInline(pApplication)) {
		    	lBuilder.append(getInlineForm(pApplication, lObjectFieldDetailBean.otherBeanMeta, pIndent+2, null, true, lObjectFieldDetailBean.objectFieldMeta.getName(), null));
		    } else {
			    if (isChildFormModal(pApplication))
			        lBuilder.append(getIndent(pIndent+1)).append("<div class=\"modal fade\" tabindex=-1><div class=\"modal-dialog modal-xl\"><div class=\"modal-content\"><div class=\"modal-body\"><div class=\"container\">");
			    lBuilder.append(getIndent(pIndent+1)).append("<div id=\"").append(lBeanFieldMeta.getName()).append("-frmMain\" class=\"xform\">");
			    lBuilder.append(getIndent(pIndent+2)).append("<header>").append(lObjectFieldDetailBean.otherBeanMeta.getDesc()).append("</header>");
			    lBuilder.append(getForm(pApplication, lObjectFieldDetailBean.otherBeanMeta, 2, 4, pIndent + 3, null, true, lObjectFieldDetailBean.objectFieldMeta.getName(), null));
			    lBuilder.append(getIndent(pIndent+2)).append("<footer>");
			    lBuilder.append(getIndent(pIndent+3)).append("<div class=\"btn-group pull-right\">");
			    lBuilder.append(getIndent(pIndent+4)).append("<button type=\"button\" class=\"btn btn-primary\" id=\"").append(lBeanFieldMeta.getName()).append("-btnSave\"><span class=\"fa fa-save\"></span></button>");
			    lBuilder.append(getIndent(pIndent+4)).append("<button type=\"button\" class=\"btn btn-close\" id=\"").append(lBeanFieldMeta.getName()).append("-btnClose\"><span class=\"fa fa-close\"></span></button>");
			    lBuilder.append(getIndent(pIndent+3)).append("</div>");
			    lBuilder.append(getIndent(pIndent+2)).append("</footer>");
			    lBuilder.append(getIndent(pIndent+1)).append("</div>");
			    if (isChildFormModal(pApplication))
			    	lBuilder.append(getIndent(pIndent+1)).append("</div></div></div></div></div>");
		    }
		    lBuilder.append(getIndent(pIndent)).append("</fieldset>");
		}
	}
    return lBuilder.toString();
}
String getInlineForm(ServletContext pApplication, BeanMeta pBeanMeta, int pIndent, String pFieldGroup, 
        boolean pMainForm, String pParent, String pFieldSetId) throws Exception {
    StringBuilder lBuilder = new StringBuilder();
    int lPtr=0;
    List<BeanFieldMeta> lFieldList = null;
    if (pFieldGroup != null) lFieldList = pBeanMeta.getDatabaseFields(pFieldGroup);
    if (lFieldList == null) lFieldList = pBeanMeta.getJsonFieldList();
    String lPrefix = (pParent != null)?(pParent + "-"):"";
    lBuilder.append(getIndent(pIndent)).append("<table id=\"").append(lPrefix).append("frmMain\" style=\"display:none\"><tr class=\"xform tpl-row\">");
    for (BeanFieldMeta lBeanFieldMeta : lFieldList) {
    	if (lBeanFieldMeta.getDataType() == DataType.OBJECT) continue;
    	if (lBeanFieldMeta.isNonJson()) continue;
    	if (lBeanFieldMeta.isAutoNum()) continue;
    	if (lBeanFieldMeta.getFieldType() == FieldType.RECORDVERSION) continue;
    	String lFieldId = lBeanFieldMeta.getName();
    	if (pParent != null) lFieldId = lPrefix + lFieldId;

    	lBuilder.append(getIndent(pIndent+1)).append("<td>");
    	appendField(lBuilder, lBeanFieldMeta, lFieldId, pIndent + 2);
        lBuilder.append(getIndent(pIndent+1)).append("</td>");
	}
    lBuilder.append(getIndent(pIndent+1)).append("<td><div class=\"btn-group\">");
    lBuilder.append(getIndent(pIndent+2)).append("<button class=\"btn btn-primary btn-xs\" id=\"").append(lPrefix).append("btnSave\"><span class=\"fa fa-save\"></span> Save</button>");
    lBuilder.append(getIndent(pIndent+2)).append("<button class=\"btn btn-close btn-xs\" id=\"").append(lPrefix).append("btnClose\"><span class=\"fa fa-close\"></span> Close</button>");
    lBuilder.append(getIndent(pIndent+1)).append("</div></td>");
    lBuilder.append(getIndent(pIndent)).append("</tr></table>");
    return lBuilder.toString();
}
void appendField(StringBuilder pBuilder, BeanFieldMeta pBeanFieldMeta, String pFieldId, int pIndent) {
    if (pBeanFieldMeta.getDataSetType() == null) {
    	pBuilder.append(getIndent(pIndent)).append("<section class=\"input\">");
        switch (pBeanFieldMeta.getDataType()) {
        case DATE:
        case DATETIME:
        case TIME:
        	pBuilder.append(getIndent(pIndent)).append("<i class=\"icon-append fa fa-clock-o\"></i>");
        	pBuilder.append(getIndent(pIndent)).append("<input type=\"text\" id=\"").append(pFieldId);
        	pBuilder.append("\" placeholder=\"").append(pBeanFieldMeta.getLabel()).append("\" data-role=\"datetimepicker\">");
            break;
        case STRING:
        case INTEGER:
        case DECIMAL:
        	pBuilder.append(getIndent(pIndent)).append("<input type=\"text\" id=\"");
        	pBuilder.append(pFieldId).append("\" placeholder=\"").append(pBeanFieldMeta.getLabel()).append("\">");
            break;
        }
        pBuilder.append(getIndent(pIndent)).append("<b class=\"tooltip tooltip-top-right\"></b></section>");
    } else {
    	pBuilder.append(getIndent(pIndent)).append("<section class=\"select\">");
    	pBuilder.append(getIndent(pIndent)).append("<select id=\"").append(pFieldId).append("\"");
        if (pBeanFieldMeta.isAllowMultiple()) {
        	pBuilder.append(" multiple=\"multiple\" data-role=\"multiselect\">");
        } else {
        	pBuilder.append("><option value=\"\">Select ").append(pBeanFieldMeta.getLabel()).append("</option>");
        }
        pBuilder.append("</select>");
        pBuilder.append(getIndent(pIndent)).append("<b class=\"tooltip tooltip-top-right\"></b><i></i></section>");
    }
}
String getIndent(int pIndent) {
    StringBuilder lIndent = new StringBuilder("\r\n");
    for (int lPtr=0;lPtr<pIndent;lPtr++) lIndent.append("\t");
    return lIndent.toString();
}
String[] getConnectionDetails(ServletContext pApplication) {
    String lJavaFolder = getJavaFolder(pApplication, false);

    if (lJavaFolder == null)
        return null;
	String lDBConnFile = lJavaFolder + File.separator + "DBConnections.properties";
	String lContents = CommonUtilities.readFile(lDBConnFile);
	String[] lRows = CommonUtilities.splitString(lContents, "\n");
	String lJdbcDriver=null,lConnectionString=null, lUserName=null, lPassword=null;
	for (String lRow : lRows) {
		String lCols[] = CommonUtilities.splitString(lRow, "=");
		if (lCols.length != 2) continue;
		String lKey = lCols[0].trim();
		String lValue = lCols[1].trim();
		if (DBHelper.JDBCDRIVER.equals(lKey)) lJdbcDriver = lValue;
		else if (DBHelper.CONNECTION_STRING.equals(lKey) || DBHelper.CONNECTION_URL.equals(lKey)) lConnectionString = lValue;
		else if (DBHelper.USERNAME.equals(lKey)) lUserName = lValue;
		else if (DBHelper.PASSWORD.equals(lKey)) lPassword = lValue;
	}
	System.out.println(lJdbcDriver + ":" + lConnectionString + ":" + lUserName + ":" + lPassword);
	return new String[]{lJdbcDriver,lConnectionString,lUserName,lPassword};
}
Connection getConnection(ServletContext pApplication) {
	Connection lConnection = null;
	String[] lDetails = getConnectionDetails(pApplication);
	try {
		Class.forName(lDetails[0]);
		lConnection = DriverManager.getConnection(lDetails[1],lDetails[2],lDetails[3]);		
	} catch (Exception lException) {
		lException.printStackTrace();
	}
	return lConnection;
}
String dropTable(ServletContext pApplication,String pConfig, boolean pAudit) throws Exception {
    Connection lConnection = null;
    Statement lStatement = null;
    String lMessage = null;
    try {
		BeanMeta lBeanMeta = getBeanMeta(pApplication,pConfig);
		lConnection = getConnection(pApplication);
		lStatement = lConnection.createStatement();
		String lTableName = lBeanMeta.getTableName() + (pAudit?"_A":"");
		lStatement.executeUpdate("DROP TABLE " + lTableName);
		lMessage = lTableName + " dropped.";
    } catch (Exception lException) {
		lMessage = "Drop table failed\n      " + lException.getMessage();
    } finally {
		if (lStatement != null)
		    lStatement.close();
		if (lConnection != null)
		    lConnection.close();
    }
    return lMessage;
}
String createTable(ServletContext pApplication,String pCode) throws Exception {
    Connection lConnection = null;
    Statement lStatement = null;
    String lMessage = null;
    try {
		lConnection = getConnection(pApplication);
		lStatement = lConnection.createStatement();
		lStatement.executeUpdate(pCode);
		lMessage = "Table created.";
    } catch (Exception lException) {
		lMessage = "Create table failed\n      " + lException.getMessage();
    } finally {
		if (lStatement != null)
		    lStatement.close();
		if (lConnection != null)
		    lConnection.close();
    }
    return lMessage;
}
String writeFile(String pPath, String pContents, boolean pForce) throws Exception {
    FileWriter lFileWriter = null;
    try {
    	File lFile = new File(pPath);
    	if (lFile.exists() && !pForce)
    	    throw new Exception("File already exists : " + pPath);
    	lFile.getParentFile().mkdirs();
    	lFileWriter = new FileWriter(lFile, false);
    	lFileWriter.write(pContents);
    	return "File created : " + pPath;
    } catch (Exception lException) {
		return lException.getMessage();
    } finally {
		if (lFileWriter != null)
		    lFileWriter.close();
    }
}
class FieldDetailBean {
    String fieldName;
    String javaDataType;
    String initCapsName;

    FieldDetailBean(String pFieldName, String pJavaDataType, String pInitCapsName) {
		super();
		fieldName = pFieldName;
		javaDataType = pJavaDataType;
		initCapsName = pInitCapsName;
    }
}
enum Relation {
	MASTER, SLAVE
}
class ObjectFieldDetailBean {
	ServletContext application;
    BeanFieldMeta objectFieldMeta;
    BeanMeta otherBeanMeta;
    ArrayList<BeanFieldMeta> referenceFieldMeta;
    Relation relation;
    String initCapsClassName, initLowerClassName;
    
    ObjectFieldDetailBean(ServletContext pApplication, BeanMeta pBeanMeta, BeanFieldMeta pObjectFieldMeta) throws Exception {
		super();
		objectFieldMeta = pObjectFieldMeta;
		application = pApplication;
		otherBeanMeta = getBeanMeta(application, pObjectFieldMeta.getObjectClassName().replace('.','/') + ".json");
		relation = pObjectFieldMeta.isAllowMultiple()?Relation.SLAVE:Relation.MASTER;
	    ArrayList<BeanFieldMeta> lReferenceFieldMeta = null; 
	    if (pObjectFieldMeta.isAllowMultiple()) referenceFieldMeta = getReferenceFields(otherBeanMeta.getDatabaseFieldList(), pBeanMeta.getPrimaryList());
	    else referenceFieldMeta = getReferenceFields(pBeanMeta.getDatabaseFieldList(), otherBeanMeta.getPrimaryList());
	    int lPos = pObjectFieldMeta.getObjectClassName().lastIndexOf('.');
	    initCapsClassName = pObjectFieldMeta.getObjectClassName().substring(lPos + 1);
	    if (initCapsClassName.endsWith("Bean")) initCapsClassName = initCapsClassName.substring(0, initCapsClassName.length()-4);
	    initLowerClassName = initLower(initCapsClassName);
    }
}%>