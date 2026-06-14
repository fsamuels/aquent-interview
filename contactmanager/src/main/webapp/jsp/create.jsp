<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://www.springframework.org/tags/form" prefix="form"%>

<t:layout>
	<jsp:attribute name="title">${contactActionDisplay} Contact</jsp:attribute>
    <jsp:body>
    	<h1>
    		<c:choose>
    			<c:when test="${contactActionDisplay eq 'Edit'}"><i class="fa fa-pencil-square-o"></i></c:when>
    			<c:otherwise><i class="fa fa-user-plus"></i></c:otherwise>
    		</c:choose>
    		${contactActionDisplay} Contact
    	</h1>
    	<form:form method="POST" modelAttribute="contact" action="${pageContext.request.contextPath}/${formAction}">
    	<table>
    		<tr>
	    		<th><form:label path="firstName"><i class="fa fa-user"></i> First Name</form:label></th>
	    		<td><form:input path="firstName" maxlength="30" /><form:errors path="firstName" cssClass="error" /></td>
	    	</tr>
    		<tr>
	    		<th><form:label path="lastName"><i class="fa fa-user"></i> Last Name</form:label></th>
	    		<td><form:input path="lastName" maxlength="30" /><form:errors path="lastName" cssClass="error" /></td>
	    	</tr>
    		<tr>
	    		<th><form:label path="email"><i class="fa fa-envelope"></i> Email Address</form:label></th>
	    		<td><form:input path="email" maxlength="30" /><form:errors path="email" cssClass="error" /></td>
	    	</tr>
    		<tr>
	    		<th><form:label path="address1"><i class="fa fa-home"></i> Street Address</form:label></th>
	    		<td><form:input path="address1" maxlength="60" /><form:errors path="address1" cssClass="error" /></td>
	    	</tr>
    		<tr>
	    		<th><form:label path="city"><i class="fa fa-building"></i> City</form:label></th>
	    		<td><form:input path="city" maxlength="30" /><form:errors path="city" cssClass="error" /></td>
	    	</tr>
    		<tr>
	    		<th><form:label path="state"><i class="fa fa-map-marker"></i> State</form:label></th>
	    		<td><form:input path="state" maxlength="2" /><form:errors path="state" cssClass="error" /></td>
	    	</tr>
    		<tr>
	    		<th><form:label path="zipCode"><i class="fa fa-map-pin"></i> Zip Code</form:label></th>
	    		<td><form:input path="zipCode" maxlength="5" /><form:errors path="zipCode" cssClass="error" /></td>
	    	</tr>
    	</table>
    	<form:hidden path="id" />
    	<div class="form-actions">
    		<input type="submit" value="Save Contact" />
    		<a class="btn btn-ghost" href="${pageContext.request.contextPath}/"><i class="fa fa-times"></i>Cancel</a>
    	</div>
    	</form:form>
    </jsp:body>
</t:layout>
