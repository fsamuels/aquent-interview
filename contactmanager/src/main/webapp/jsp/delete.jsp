<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@taglib uri="http://www.springframework.org/tags/form" prefix="form"%>

<t:layout>
	<jsp:attribute name="title">Delete Contact</jsp:attribute>
    <jsp:body>
    	<h1><i class="fa fa-trash-o"></i>Delete Contact</h1>
    	<form:form method="POST" modelAttribute="contact" action="${pageContext.request.contextPath}/delete/${contact.id}" data-confirm-delete="Delete ${contact.firstName} ${contact.lastName}?">

			<div class="confirm-box">
				<i class="fa fa-exclamation-triangle"></i>
				<p class="lead">You are about to delete <strong>${contact.firstName} ${contact.lastName}</strong>.<br/>Are you absolutely sure?</p>
			</div>

			<div class="form-actions">
	    		<input type="submit" class="btn-danger" value="Yes, Delete Forever" />
	    		<a class="btn btn-ghost" href="${pageContext.request.contextPath}/"><i class="fa fa-times"></i>Cancel</a>
			</div>

    	</form:form>
    </jsp:body>
</t:layout>
