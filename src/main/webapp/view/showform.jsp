<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Form</title>
<link type="text/css" rel="stylesheet"
      href="${pageContext.request.contextPath}/style.css">
</head>

<body>

<h2>Customer Registration Form</h2>

<form:form action="${pageContext.request.contextPath}/registerCustomer"
           modelAttribute="customer"
           method="post">

    <form:hidden path="id"/>

    <table>
        <tr>
            <th>Customer FirstName</th>
            <td><form:input path="firstName"/></td>
        </tr>

        <tr>
            <th>Customer LastName</th>
            <td><form:input path="lastName"/></td>
        </tr>

        <tr>
            <th>Customer City</th>
            <td><form:input path="city"/></td>
        </tr>

        <tr>
    <td colspan="2">
        <input type="submit" value="Register"/>
    </td>
</tr>
    </table>
	<a href="${pageContext.request.contextPath}/cxinfo"
   class="back-button">
    Back to Customers
</a>
</form:form>

</body>
</html>