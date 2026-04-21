/**
 * 
 */
/*
{{#times 10}}
<span>{{this}}</span>
{{/times}}
*/
Handlebars.registerHelper('times', function(n, block) {
    var accum = '';
    for(var i = 0; i < n; ++i)
        accum += block.fn(i);
    return accum;
});
/*
{{#for 0 10 2}}
    <span>{{this}}</span>
{{/for}}
 */
 Handlebars.registerHelper('for', function(from, to, incr, block) {
        var accum = '';
        for(var i = from; i < to; i += incr)
            accum += block.fn(i);
        return accum;
});
/*
 {{#compare unicorns ponies operator="<"}}
I knew it, unicorns are just low-quality ponies!
{{/compare}}
 */
Handlebars.registerHelper("compare", function(lvalue, rvalue, options) {
    if (arguments.length < 3)
        throw new Error("Handlerbars Helper 'compare' needs 2 parameters");
    var operator = options.hash.operator || "==";
    var operators = {
            '==':       function(l,r) { return l == r; },
            '===':      function(l,r) { return l === r; },
            '!=':       function(l,r) { return l != r; },
            '<':        function(l,r) { return l < r; },
            '>':        function(l,r) { return l > r; },
            '<=':       function(l,r) { return l <= r; },
            '>=':       function(l,r) { return l >= r; },
            'typeof':   function(l,r) { return typeof l == r; }
        };

    if (!operators[operator])
        throw new Error("Handlerbars Helper 'compare' doesn't know the operator "+operator);
    var result = operators[operator](lvalue,rvalue);
    if( result ) {
        return options.fn(this);
    } else {
        return options.inverse(this);
    }
});

//{{#ifCond var1 '==' var2}}
Handlebars.registerHelper('ifCond', function (v1, operator, v2, options) {

    switch (operator) {
        case '==':
            return (v1 == v2) ? options.fn(this) : options.inverse(this);
        case '===':
            return (v1 === v2) ? options.fn(this) : options.inverse(this);
        case '<':
            return (v1 < v2) ? options.fn(this) : options.inverse(this);
        case '<=':
            return (v1 <= v2) ? options.fn(this) : options.inverse(this);
        case '>':
            return (v1 > v2) ? options.fn(this) : options.inverse(this);
        case '>=':
            return (v1 >= v2) ? options.fn(this) : options.inverse(this);
        case '&&':
            return (v1 && v2) ? options.fn(this) : options.inverse(this);
        case '||':
            return (v1 || v2) ? options.fn(this) : options.inverse(this);
        case '!=':
            return (v1 != v2) ? options.fn(this) : options.inverse(this);
        default:
            return options.inverse(this);
    }
});

Handlebars.registerHelper('ifIn', function () {
	var lLen=arguments.length;
	if (lLen < 3) return "";
	var lFound = false;
	for (var lPtr=1;(lPtr<lLen-1)&&!lFound;lPtr++)
		lFound = (arguments[0]==arguments[lPtr]);
	var lOptions=arguments[lLen-1];
	return lFound?lOptions.fn(this):lOptions.inverse(this);
});

Handlebars.registerHelper('ifHasAccess', function (pSecKey, options) {
	if (loginData.secKeys[pSecKey]!=null) return options.fn(this);
	else options.inverse(this);
});
Handlebars.registerHelper('formatDec', function(options) {
var handleBarDecFormatter = new NumberFormatter("##,##,##,##0.00##");
  return new Handlebars.SafeString(handleBarDecFormatter.formatNumber(options.fn(this)));
});
Handlebars.registerHelper('formatDate', function(options) {
	return new Handlebars.SafeString(dateFormatter.formatDate(new Date(options.fn(this))));
});
Handlebars.registerHelper('formatTime', function(options) {
	return new Handlebars.SafeString(timeFormatter.formatDate(new Date(options.fn(this))));
});
Handlebars.registerHelper('formatDateTime', function(options) {
	return new Handlebars.SafeString(dateTimeFormatter.formatDate(new Date(options.fn(this))));
});
//{{#truncate var1 10}}
Handlebars.registerHelper ('truncate', function (str, len, tooltip) {
	if (!str)
		return str;
	if (Array.isArray(str))
		str = str.join(", ");
    //if (str.length > len && str.length > 0) {
	if(str && str.length > len) {
        var new_str = str + " ";
        new_str = str;
        new_str = str.substr (0, len);
        //new_str = str.substr (0, new_str.lastIndexOf(" "));
        new_str = (new_str.length > 0) ? new_str : str.substr (0, len);
        new_str = '<span class="label-tooltip">'+new_str+'... <b class="tooltip '+tooltip+'">'
        	+'<div>'+str+'</div></b></span>';        
        return new Handlebars.SafeString(new_str); 
    }
    return str;
});
//{{{trimString value 0 300}}}
Handlebars.registerHelper('trimString', function(passedString, startstring, endstring) {
   var theString = passedString.substring( startstring, endstring );
   return new Handlebars.SafeString(theString)
});
//{{ escape name }} # expects to escape any ' or " \\\\
Handlebars.registerHelper('escape', function(variable) {
  return variable.replace(/(['"\\])/g, '\\$1');
});