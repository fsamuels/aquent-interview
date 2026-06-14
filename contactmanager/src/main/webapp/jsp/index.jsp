<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<t:layout>
	<jsp:attribute name="title">Contact Manager</jsp:attribute>
    <jsp:body>
    	<h1><i class="fa fa-users"></i>Your Contacts</h1>
    	<c:choose>
    		<c:when test="${empty contacts}">
    			<div class="empty-state">
    				<i class="fa fa-address-book-o"></i>
    				<p>No contacts yet &mdash; your rolodex is feeling lonely!</p>
    			</div>
    		</c:when>
    		<c:otherwise>
		    	<table>
		    		<tr>
			    		<th><i class="fa fa-user"></i> First Name</th>
			    		<th><i class="fa fa-user"></i> Last Name</th>
			    		<th><i class="fa fa-envelope"></i> Email Address</th>
			    		<th><i class="fa fa-cogs"></i> Actions</th>
			    	</tr>
			    	<c:forEach var="contact" items="${contacts}">
			    	<tr>
			    		<td>${contact.firstName}</td>
			    		<td>${contact.lastName}</td>
			    		<td>${contact.email}</td>
			    		<td class="actions">
			    			<a class="btn btn-warning btn-sm" href="edit/${contact.id}"><i class="fa fa-pencil"></i>Edit</a>
			    			<a class="btn btn-danger btn-sm" href="delete/${contact.id}"><i class="fa fa-trash-o"></i>Delete</a>
			    		</td>
			    	</tr>
			    	</c:forEach>
		    	</table>
    		</c:otherwise>
    	</c:choose>
    	<div class="toolbar">
    		<a class="btn" href="create"><i class="fa fa-plus-circle"></i>Create Contact</a>
    	</div>
    </jsp:body>
</t:layout>
