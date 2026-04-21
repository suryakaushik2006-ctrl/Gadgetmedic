<%@page import="com.xlx.commonn.IKeyValEnumInterface,java.util.TreeMap,java.util.Map,java.util.HashMap,java.util.ArrayList,com.xlx.commonn.bean.BeanFieldMeta.DataType, com.xlx.commonn.bean.BeanFieldMeta, com.xlx.commonn.bean.BeanMeta,com.xlx.commonn.bean.BeanFieldMeta.DataSetType"%><%@include file="common.jsp"%><%!%><%String lConfig = request.getParameter("config");
BeanMeta lBeanMeta = getBeanMeta(application,lConfig);
String[] lPackageClass = getPackageClassName(lConfig);
String lPackage = lPackageClass[0];
String lClassName = lPackageClass[1];
String lLowerClassName = initLower(lClassName);
ArrayList<ObjectFieldDetailBean> lAllOtherBeanFields = new ArrayList<ObjectFieldDetailBean>();
for (BeanFieldMeta lBeanFieldMeta : lBeanMeta.getDatabaseFieldList()) {
    if (lBeanFieldMeta.getDataType() != DataType.OBJECT) continue;
    if (lBeanFieldMeta.isNonJson()) continue;
    ObjectFieldDetailBean lObjectFieldDetailBean = new ObjectFieldDetailBean(application, lBeanMeta, lBeanFieldMeta);
    lAllOtherBeanFields.add(lObjectFieldDetailBean);
}%>package <%=lPackage%>.bo;

import java.sql.Connection;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import <%=lPackage %>.bean.<%=lClassName%>Bean;
<%
for (ObjectFieldDetailBean lObjectFieldDetailBean : lAllOtherBeanFields) {
%>import <%=lObjectFieldDetailBean.objectFieldMeta.getObjectClassName() %>;
<%
}
%>
import com.xlx.commonn.CommonBusinessException;
import com.xlx.commonn.ExecutionContext;
import com.xlx.commonn.GenericDAO;
import com.xlx.commonn.bean.BeanMeta;
import com.xlx.commonn.user.bean.IAppUserBean;

public class <%=lClassName%>BO {

	public static final Logger logger = LoggerFactory.getLogger(<%=lClassName%>BO.class);
    
    private GenericDAO<<%=lClassName%>Bean> <%=lLowerClassName%>DAO;
<%
for (ObjectFieldDetailBean lObjectFieldDetailBean : lAllOtherBeanFields) {
%>    private GenericDAO<<%=lObjectFieldDetailBean.initCapsClassName %>Bean> <%=lObjectFieldDetailBean.initLowerClassName %>DAO;
<%
}
%>
    public <%=lClassName%>BO() {
        super();
        <%=lLowerClassName%>DAO = new GenericDAO<<%=lClassName%>Bean>(<%=lClassName%>Bean.class);
<%
for (ObjectFieldDetailBean lObjectFieldDetailBean : lAllOtherBeanFields) {
%>        <%=lObjectFieldDetailBean.initLowerClassName %>DAO = new GenericDAO<<%=lObjectFieldDetailBean.initCapsClassName %>Bean>(<%=lObjectFieldDetailBean.initCapsClassName %>Bean.class);
<%
}
%>    }
    
    public <%=lClassName%>Bean findBean(ExecutionContext pExecutionContext, 
        <%=lClassName%>Bean pFilterBean) throws Exception {
        <%=lClassName%>Bean l<%=lClassName%>Bean = <%=lLowerClassName%>DAO.findByPrimaryKey(pExecutionContext.getConnection(), pFilterBean);
        if (l<%=lClassName%>Bean == null) 
            throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
<%
if (lAllOtherBeanFields.size() > 0) {    
%>
        if (l<%=lClassName%>Bean != null) {
<%
for (ObjectFieldDetailBean lObjectFieldDetailBean : lAllOtherBeanFields) {
    if (lObjectFieldDetailBean.referenceFieldMeta == null) continue;
    int lCount = lObjectFieldDetailBean.referenceFieldMeta.size();
    if (lObjectFieldDetailBean.relation == Relation.MASTER) {
        for (int lPtr=0; lPtr<lCount; lPtr++) {
            BeanFieldMeta lRefFieldMeta = lObjectFieldDetailBean.referenceFieldMeta.get(lPtr);
%>            <%=lPtr==0?"if "+(lCount>1?"(":""):"        && " %>(l<%=lClassName%>Bean.get<%=initCaps(lRefFieldMeta.getName()) %>() != null)<%=lPtr==lCount-1?(lCount>1?")":"")+" {":"" %>
<%            
        }
%>                <%=lObjectFieldDetailBean.initCapsClassName%>Bean l<%=lObjectFieldDetailBean.initCapsClassName%>Bean = new <%=lObjectFieldDetailBean.initCapsClassName%>Bean();
<%
        for (int lPtr=0; lPtr<lCount; lPtr++) {
            BeanFieldMeta lRefFieldMeta = lObjectFieldDetailBean.referenceFieldMeta.get(lPtr);
            BeanFieldMeta lRemoteFieldMeta = lObjectFieldDetailBean.otherBeanMeta.getPrimaryList().get(lPtr);
%>                l<%=lObjectFieldDetailBean.initCapsClassName%>Bean.set<%=initCaps(lRemoteFieldMeta.getName()) %>(l<%=lClassName%>Bean.get<%=initCaps(lRefFieldMeta.getName()) %>());
<%
        }
%>                l<%=lObjectFieldDetailBean.initCapsClassName%>Bean = <%=lObjectFieldDetailBean.initLowerClassName%>DAO.findByPrimaryKey(pExecutionContext.getConnection(), l<%=lObjectFieldDetailBean.initCapsClassName%>Bean);
                l<%=lClassName%>Bean.set<%=initCaps(lObjectFieldDetailBean.objectFieldMeta.getName()) %>(l<%=lObjectFieldDetailBean.initCapsClassName%>Bean);
            }
<%
    } else {
%>            <%=lObjectFieldDetailBean.initCapsClassName%>Bean l<%=lObjectFieldDetailBean.initCapsClassName%>Bean = new <%=lObjectFieldDetailBean.initCapsClassName%>Bean();
<%
        for (int lPtr=0; lPtr<lCount; lPtr++) {
            BeanFieldMeta lRefFieldMeta = lObjectFieldDetailBean.referenceFieldMeta.get(lPtr);
            BeanFieldMeta lRemoteFieldMeta = lBeanMeta.getPrimaryList().get(lPtr);
%>            l<%=lObjectFieldDetailBean.initCapsClassName%>Bean.set<%=initCaps(lRefFieldMeta.getName()) %>(l<%=lClassName%>Bean.get<%=initCaps(lRemoteFieldMeta.getName()) %>());
<%
        }
%>            List<<%=lObjectFieldDetailBean.initCapsClassName%>Bean> l<%=lObjectFieldDetailBean.initCapsClassName%>List = <%=lObjectFieldDetailBean.initLowerClassName%>DAO.findList(pExecutionContext.getConnection(), l<%=lObjectFieldDetailBean.initCapsClassName%>Bean, null);
            l<%=lClassName%>Bean.set<%=initCaps(lObjectFieldDetailBean.objectFieldMeta.getName()) %>(l<%=lObjectFieldDetailBean.initCapsClassName%>List);
<%
    }
}
%>        }
<%
}
%>  
        return l<%=lClassName%>Bean;
    }
    
    public List<<%=lClassName%>Bean> findList(ExecutionContext pExecutionContext, <%=lClassName%>Bean pFilterBean, 
        List<String> pColumnList, IAppUserBean pUserBean) throws Exception {
        return <%=lLowerClassName%>DAO.findList(pExecutionContext.getConnection(), pFilterBean, pColumnList);
    }
    
    public void save(ExecutionContext pExecutionContext, <%=lClassName%>Bean p<%=lClassName%>Bean, IAppUserBean pUserBean, 
        boolean pNew) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();
        <%=lClassName%>Bean lOld<%=lClassName%>Bean = null;
        if (pNew) {
<%
for (ObjectFieldDetailBean lObjectFieldDetailBean : lAllOtherBeanFields) {
    if (lObjectFieldDetailBean.referenceFieldMeta == null) continue;
    int lCount = lObjectFieldDetailBean.referenceFieldMeta.size();
    if (lObjectFieldDetailBean.relation == Relation.MASTER) {
%>            <%=lObjectFieldDetailBean.initCapsClassName%>Bean l<%=lObjectFieldDetailBean.initCapsClassName%>Bean = p<%=lClassName%>Bean.get<%=initCaps(lObjectFieldDetailBean.objectFieldMeta.getName()) %>();
<%
        if (lObjectFieldDetailBean.otherBeanMeta.getCreatorField() != null) {
%>            l<%=lObjectFieldDetailBean.initCapsClassName%>Bean.set<%=initCaps(lObjectFieldDetailBean.otherBeanMeta.getCreatorField().getName()) %>(pUserBean.getId());
<%
        }
%>
            <%=lObjectFieldDetailBean.initLowerClassName%>DAO.insert(lConnection, l<%=lObjectFieldDetailBean.initCapsClassName%>Bean);
<%
        for (int lPtr=0; lPtr<lCount; lPtr++) {
            BeanFieldMeta lRefFieldMeta = lObjectFieldDetailBean.referenceFieldMeta.get(lPtr);
            BeanFieldMeta lRemoteFieldMeta = lObjectFieldDetailBean.otherBeanMeta.getPrimaryList().get(lPtr);
%>            p<%=lClassName%>Bean.set<%=initCaps(lRefFieldMeta.getName()) %>(l<%=lObjectFieldDetailBean.initCapsClassName%>Bean.get<%=initCaps(lRemoteFieldMeta.getName()) %>());
<%
        }
    }
}
%>
<%
if (lBeanMeta.getCreatorField() != null) {
%>            p<%=lClassName%>Bean.set<%=initCaps(lBeanMeta.getCreatorField().getName()) %>(pUserBean.getId());
<%
}
%>            <%=lLowerClassName%>DAO.insert(lConnection, p<%=lClassName%>Bean);
<%

%>        } else {
            lOld<%=lClassName%>Bean = findBean(pExecutionContext, p<%=lClassName%>Bean);
            
<%
for (ObjectFieldDetailBean lObjectFieldDetailBean : lAllOtherBeanFields) {
    if (lObjectFieldDetailBean.referenceFieldMeta == null) continue;
    int lCount = lObjectFieldDetailBean.referenceFieldMeta.size();
    if (lObjectFieldDetailBean.relation == Relation.MASTER) {
%>            <%=lObjectFieldDetailBean.initCapsClassName%>Bean l<%=lObjectFieldDetailBean.initCapsClassName%>Bean = p<%=lClassName%>Bean.get<%=initCaps(lObjectFieldDetailBean.objectFieldMeta.getName()) %>();
<%
for (int lPtr=0; lPtr<lCount; lPtr++) {
    BeanFieldMeta lRefFieldMeta = lObjectFieldDetailBean.referenceFieldMeta.get(lPtr);
    BeanFieldMeta lRemoteFieldMeta = lObjectFieldDetailBean.otherBeanMeta.getPrimaryList().get(lPtr);
%>            p<%=lClassName%>Bean.set<%=initCaps(lRefFieldMeta.getName()) %>(lOld<%=lClassName%>Bean.get<%=initCaps(lRefFieldMeta.getName()) %>());
            l<%=lObjectFieldDetailBean.initCapsClassName%>Bean.set<%=initCaps(lRemoteFieldMeta.getName()) %>(lOld<%=lClassName%>Bean.get<%=initCaps(lRefFieldMeta.getName()) %>());
<%
}
        if (lObjectFieldDetailBean.otherBeanMeta.getUpdatorField() != null) {
%>            l<%=lObjectFieldDetailBean.initCapsClassName%>Bean.set<%=initCaps(lObjectFieldDetailBean.otherBeanMeta.getUpdatorField().getName()) %>(pUserBean.getId());
<%
        }
%>
            if (<%=lObjectFieldDetailBean.initLowerClassName%>DAO.update(lConnection, l<%=lObjectFieldDetailBean.initCapsClassName%>Bean, BeanMeta.FIELDGROUP_UPDATE) == 0)
                throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
<%
    }
}
%>
<%
if (lBeanMeta.getUpdatorField() != null) {
%>            p<%=lClassName%>Bean.set<%=initCaps(lBeanMeta.getUpdatorField().getName()) %>(pUserBean.getId());
<%
}
%>            if (<%=lLowerClassName%>DAO.update(lConnection, p<%=lClassName%>Bean, BeanMeta.FIELDGROUP_UPDATE) == 0)
                throw new CommonBusinessException(CommonBusinessException.RECORD_NOT_FOUND);
<%

%>        }
<%
for (ObjectFieldDetailBean lObjectFieldDetailBean : lAllOtherBeanFields) {
    if (lObjectFieldDetailBean.referenceFieldMeta == null) continue;
    int lCount = lObjectFieldDetailBean.referenceFieldMeta.size();
    if (lObjectFieldDetailBean.relation == Relation.SLAVE) {
%>
        List<<%=lObjectFieldDetailBean.initCapsClassName%>Bean> lOld<%=lObjectFieldDetailBean.initCapsClassName%>BeanList = lOld<%=lClassName%>Bean==null?null:lOld<%=lClassName%>Bean.get<%=initCaps(lObjectFieldDetailBean.objectFieldMeta.getName()) %>();
        Map<Object, <%=lObjectFieldDetailBean.initCapsClassName%>Bean> lOld<%=lObjectFieldDetailBean.initCapsClassName%>BeanMap = null;
        if ((lOld<%=lObjectFieldDetailBean.initCapsClassName%>BeanList != null) && (lOld<%=lObjectFieldDetailBean.initCapsClassName%>BeanList.size() > 0)) {
            lOld<%=lObjectFieldDetailBean.initCapsClassName%>BeanMap = new HashMap<Object, <%=lObjectFieldDetailBean.initCapsClassName%>Bean>();
            for (<%=lObjectFieldDetailBean.initCapsClassName%>Bean l<%=lObjectFieldDetailBean.initCapsClassName%>Bean : lOld<%=lObjectFieldDetailBean.initCapsClassName%>BeanList)
                lOld<%=lObjectFieldDetailBean.initCapsClassName%>BeanMap.put(<%=lObjectFieldDetailBean.initLowerClassName%>DAO.getPrimaryKey(l<%=lObjectFieldDetailBean.initCapsClassName%>Bean), l<%=lObjectFieldDetailBean.initCapsClassName%>Bean);
        }
        List<<%=lObjectFieldDetailBean.initCapsClassName%>Bean> l<%=lObjectFieldDetailBean.initCapsClassName%>BeanList = p<%=lClassName%>Bean.get<%=initCaps(lObjectFieldDetailBean.objectFieldMeta.getName()) %>();
        if (l<%=lObjectFieldDetailBean.initCapsClassName%>BeanList != null) {
            int lCount = l<%=lObjectFieldDetailBean.initCapsClassName%>BeanList.size();
            for (int lPtr=0;lPtr<lCount;lPtr++) {
                <%=lObjectFieldDetailBean.initCapsClassName%>Bean l<%=lObjectFieldDetailBean.initCapsClassName%>Bean = l<%=lObjectFieldDetailBean.initCapsClassName%>BeanList.get(lPtr);
<%
        for (int lPtr=0; lPtr<lCount; lPtr++) {
            BeanFieldMeta lRefFieldMeta = lObjectFieldDetailBean.referenceFieldMeta.get(lPtr);
            BeanFieldMeta lPrimaryFieldMeta = lBeanMeta.getPrimaryList().get(lPtr);            
%>                l<%=lObjectFieldDetailBean.initCapsClassName%>Bean.set<%=initCaps(lRefFieldMeta.getName()) %>(p<%=lClassName%>Bean.get<%=initCaps(lPrimaryFieldMeta.getName()) %>());
<%
        }
%>
                <%=lObjectFieldDetailBean.initCapsClassName%>Bean lOld<%=lObjectFieldDetailBean.initCapsClassName%>Bean = 
                        lOld<%=lObjectFieldDetailBean.initCapsClassName%>BeanMap==null?null:lOld<%=lObjectFieldDetailBean.initCapsClassName%>BeanMap.remove(<%=lObjectFieldDetailBean.initLowerClassName%>DAO.getPrimaryKey(l<%=lObjectFieldDetailBean.initCapsClassName%>Bean));
                if (lOld<%=lObjectFieldDetailBean.initCapsClassName%>Bean == null) {
<%
        if (lObjectFieldDetailBean.otherBeanMeta.getCreatorField() != null) {
%>                    l<%=lObjectFieldDetailBean.initCapsClassName%>Bean.set<%=initCaps(lObjectFieldDetailBean.otherBeanMeta.getCreatorField().getName()) %>(pUserBean.getId());
<%
        }
%>                    <%=lObjectFieldDetailBean.initLowerClassName%>DAO.insert(lConnection, l<%=lObjectFieldDetailBean.initCapsClassName%>Bean);
                } else {
<%
        if (lObjectFieldDetailBean.otherBeanMeta.getUpdatorField() != null) {
%>                    l<%=lObjectFieldDetailBean.initCapsClassName%>Bean.set<%=initCaps(lObjectFieldDetailBean.otherBeanMeta.getUpdatorField().getName()) %>(pUserBean.getId());
<%
        }
%>                    <%=lObjectFieldDetailBean.initLowerClassName%>DAO.update(lConnection, l<%=lObjectFieldDetailBean.initCapsClassName%>Bean, BeanMeta.FIELDGROUP_UPDATE);
                }
            }
        }
        // delete
        if (lOld<%=lObjectFieldDetailBean.initCapsClassName%>BeanMap != null) {
            for (<%=lObjectFieldDetailBean.initCapsClassName%>Bean l<%=lObjectFieldDetailBean.initCapsClassName%>Bean : lOld<%=lObjectFieldDetailBean.initCapsClassName%>BeanMap.values()) {
<%
        if (lObjectFieldDetailBean.otherBeanMeta.getUpdatorField() != null) {
%>                l<%=lObjectFieldDetailBean.initCapsClassName%>Bean.set<%=initCaps(lObjectFieldDetailBean.otherBeanMeta.getUpdatorField().getName()) %>(pUserBean.getId());
<%
        }
%>                <%=lObjectFieldDetailBean.initLowerClassName%>DAO.delete(lConnection, l<%=lObjectFieldDetailBean.initCapsClassName%>Bean);
            }
        }
<%
    }
}
%>
        pExecutionContext.commitAndDispose();
    }
    
    public void delete(ExecutionContext pExecutionContext, <%=lClassName%>Bean pFilterBean, 
        IAppUserBean pUserBean) throws Exception {
        pExecutionContext.setAutoCommit(false);
        Connection lConnection = pExecutionContext.getConnection();

        <%=lClassName%>Bean l<%=lClassName%>Bean = findBean(pExecutionContext, pFilterBean);
<%
if (lBeanMeta.getUpdatorField() != null) {
%>        l<%=lClassName%>Bean.set<%=initCaps(lBeanMeta.getUpdatorField().getName()) %>(pUserBean.getId());
<%
}
%>        <%=lLowerClassName%>DAO.delete(lConnection, l<%=lClassName%>Bean);        

<%
for (ObjectFieldDetailBean lObjectFieldDetailBean : lAllOtherBeanFields) {
    if (lObjectFieldDetailBean.relation == Relation.MASTER) {
%>        <%=lObjectFieldDetailBean.initCapsClassName%>Bean l<%=lObjectFieldDetailBean.initCapsClassName%>Bean = l<%=lClassName%>Bean.get<%=initCaps(lObjectFieldDetailBean.objectFieldMeta.getName()) %>();
<%
		if (lObjectFieldDetailBean.otherBeanMeta.getUpdatorField() != null) {
%>        l<%=lObjectFieldDetailBean.initCapsClassName%>Bean.set<%=initCaps(lObjectFieldDetailBean.otherBeanMeta.getUpdatorField().getName()) %>(pUserBean.getId());
<%
		}
%>        <%=lObjectFieldDetailBean.initLowerClassName%>DAO.delete(lConnection, l<%=lObjectFieldDetailBean.initCapsClassName%>Bean);
<%
    }
}
for (ObjectFieldDetailBean lObjectFieldDetailBean : lAllOtherBeanFields) {
    if (lObjectFieldDetailBean.relation == Relation.SLAVE) {
%>
        List<<%=lObjectFieldDetailBean.initCapsClassName%>Bean> l<%=lObjectFieldDetailBean.initCapsClassName%>BeanList = l<%=lClassName%>Bean.get<%=initCaps(lObjectFieldDetailBean.objectFieldMeta.getName()) %>();
        if (l<%=lObjectFieldDetailBean.initCapsClassName%>BeanList != null) {
            for (<%=lObjectFieldDetailBean.initCapsClassName%>Bean l<%=lObjectFieldDetailBean.initCapsClassName%>Bean : l<%=lObjectFieldDetailBean.initCapsClassName%>BeanList) {
<%
        if (lObjectFieldDetailBean.otherBeanMeta.getUpdatorField() != null) {
%>                l<%=lObjectFieldDetailBean.initCapsClassName%>Bean.set<%=initCaps(lObjectFieldDetailBean.otherBeanMeta.getUpdatorField().getName()) %>(pUserBean.getId());
<%
        }
%>                <%=lObjectFieldDetailBean.initLowerClassName%>DAO.delete(lConnection, l<%=lObjectFieldDetailBean.initCapsClassName%>Bean);
            }
        }
<%
    }
}
%>
        pExecutionContext.commitAndDispose();
    }
    
}
