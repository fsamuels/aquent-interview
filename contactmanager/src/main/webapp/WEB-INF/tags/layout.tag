<%@tag description="Main Layout" pageEncoding="UTF-8"%>
<%@attribute name="title" fragment="true" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title><jsp:invoke fragment="title"/></title>
<!-- 2014 was a simpler, shinier time -->
<link rel="stylesheet" type="text/css" href="//maxcdn.bootstrapcdn.com/font-awesome/4.2.0/css/font-awesome.min.css" />
<link rel="stylesheet" type="text/css" href="//fonts.googleapis.com/css?family=Lato:300,400,700,900|Montserrat:400,700" />
<link rel="stylesheet" type="text/css" media="all" href="${pageContext.request.contextPath}/css/contactmanager.css" />
<script src="${pageContext.request.contextPath}/js/contactmanager.js" defer></script>
</head>

<body>
<header class="site-header">
	<div class="header-inner">
		<a class="brand" href="${pageContext.request.contextPath}/">
			<i class="fa fa-address-book-o"></i>
			<span class="brand-text">Contact<strong>Manager</strong></span>
			<sup class="brand-badge">PRO</sup>
		</a>
		<p class="tagline"><i class="fa fa-bolt"></i> Synergizing your rolodex in the cloud since 2014</p>
	</div>
	<div class="header-glare"></div>
</header>

<main class="page">
	<div class="card">
		<jsp:doBody/>
	</div>
</main>

<footer class="site-footer">
	<p>
		<i class="fa fa-copyright"></i> 2014 ContactManager Pro &mdash;
		<i class="fa fa-html5"></i> Powered by HTML5 &amp; Web 2.0 &nbsp;|&nbsp;
		<i class="fa fa-heart"></i> Made with passion
	</p>
	<p class="badges">
		<span class="footer-badge"><i class="fa fa-check-circle"></i> Mobile Ready</span>
		<span class="footer-badge"><i class="fa fa-lock"></i> 256-bit Secure</span>
		<span class="footer-badge"><i class="fa fa-rocket"></i> Blazing Fast</span>
	</p>
</footer>
</body>

</html>
