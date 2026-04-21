 <script id="menulist-template" type="x-handlebars-template">
{{#each items}} {{! Each item is an "li" }}
	{{#if items}} {{! Within the context of the current item }}
	<li class="treeview {{attr.class}}">
	    <a href="#">
	        <i class="fa {{attr.icon}}"></i>
	        <span>{{label}}</span>
	        <i class="fa fa-angle-left pull-right"></i>
	    </a>
	    <ul class="treeview-menu">
	        {{> menulist-template}} {{! Recursively render the partial }}
	    </ul>
	</li>
	{{else}}
	<li class="{{attr.class}}">
	    <a href="{{#if action}}{{action}}{{/if}}">
	        <i class="fa {{attr.icon}}"></i> <span>{{label}}</span>
	    </a>
	</li>
	{{/if}}
{{/each}}
</script>
<script id="side-menu-template" type="x-handlebars-template">
    {{> menulist-template}}
</script>
<%
String lTitle = request.getParameter("title");
String lDesc = request.getParameter("desc");
if (lTitle == null) lTitle = "TITLE";
if (lDesc == null) lDesc = "";
%>
        <!-- header logo: style can be found in header.less -->

        <header class="header">
            <a href="home" class="logo">
                <img src="../images/logo.png" class="icon" border=0 title="TITLE"/>
            </a>
            <!-- Header Navbar: style can be found in header.less -->
            <nav class="navbar navbar-static-top" role="navigation">
                <!-- Sidebar toggle button-->
                <a href="#" class="navbar-btn sidebar-toggle" data-toggle="offcanvas" role="button">
                    <span class="sr-only">Toggle navigation</span>
                    <span class="icon-bar"></span>
                    <span class="icon-bar"></span>
                    <span class="icon-bar"></span>
                </a>
                <h4 class="title hidden-md hidden-sm hidden-xs spnCompany"></h4>
                <div class="navbar-right">
                    <ul class="nav navbar-nav">
                    	<li class="user user-menu state-login">
                    		<a href="#"><i class="fa fa-clock-o hidden-xs"></i><span id="spnDate"></span> <span id="spnTime"></span></a>
                    	</li>
                        <!-- User Account: style can be found in dropdown.less -->
                        <li class="user user-menu state-logout">
                        	<a href="login"><i class="fa fa-sign-in"></i> Sign In</a>
                        </li>
                        <li class="dropdown user user-menu state-login">
                            <a href="#" class="dropdown-toggle" data-toggle="dropdown">
                                <i class="glyphicon glyphicon-user"></i>
                                <span><span  id="spnUser" class="hidden-xs"></span> <i class="caret"></i></span>
                            </a>
                            <ul class="dropdown-menu">
                                <li class="user-header bg-light-blue">
                                    <p>
                                    	<span id="spnLoginId"></span><br>
                                        <span id="spnUserFull"></span><br>
                                        <span class="spnCompany"></span>
                                        <div id="spnEntityTypeDesc"></div>
                                    </p>
                                </li>
                                <li class="user-body">
                                    <div class="pull-left">
                                        <a href="javascript:showRemotePage('security','modal-sm', false, 'Security Settings')" class="btn btn-link btn-flat"><span class="fa fa-user-secret"></span> Security</a>
                                    </div>
                                    <div class="pull-right">
                                        <a href="javascript:showRemotePage('user?lgn=true&CHGPASS=Y','modal-sm')" class="btn btn-link btn-flat"><span class="fa fa-key"></span> Change Password</a>
                                    </div>
                                </li>
                                <li class="user-footer">
                                	<button type="button" class="btn btn-default btn-flat btn-block" onClick="javascript:logout()"><span class="fa fa-sign-out"></span> Sign out</button>
                                </li>
                            </ul>
                        </li>
                    </ul>
                </div>
            </nav>
        </header>
        <div class="wrapper row-offcanvas row-offcanvas-left">
            <!-- Left side column. contains the logo and sidebar -->
            <aside class="left-side sidebar-offcanvas">                
                <!-- sidebar: style can be found in sidebar.less -->
                <section class="sidebar">
                    <ul class="sidebar-menu" id="ul-sidebar-menu">
                    </ul>
                </section>
                <!-- /.sidebar -->
            </aside>
            <!-- Right side column. Contains the navbar and content of the page -->
            <aside class="right-side">                
			<div class="content-header">
		       <h1 style='display:inline-block; padding: 4px 15px;' id="divPageTitle">
		           <span><%=lTitle %></span>
		           <small><%=lDesc %></small>
		       </h1>
		       <div class="pull-right" id="divPageSumm" style="padding:5px;"></div>
		       <div id="divTimeLeft" class="pull-right bg-orange" style="padding:5px;display:none"><span></span> <a class="btn btn-success btn-xs" href="javascript:" onClick="javascript:refreshSession()" title="Click to stop session from expiring."><span class="fa fa-hand-stop-o"></span></a></div>
		    </div>
            