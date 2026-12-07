<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CRM APPLICATION</title>

<link type="text/css" rel="stylesheet"
      href="${pageContext.request.contextPath}/style.css">

</head>
<body>

<div id="Wallpaper">
    <div id="header">
        <h1>Customer Relationship Management Application</h1>
    </div>
</div>

<div id="Container">
    <div id="content">

        <input type="button"
               value="Register Customer"
               onclick="window.location.href='${pageContext.request.contextPath}/showForm'; return false;"
               class="add-button"/>

        <table border="1">

            <tr>
                <th>FirstName</th>
                <th>LastName</th>
                <th>City</th>
                <th>Update Data</th>
                <th>Delete Data</th>
            </tr>

            <c:forEach var="cx" items="${customer}">

                <c:url var="updateLink" value="/updateForm">
                    <c:param name="cxid" value="${cx.id}"/>
                </c:url>

                <c:url var="deleteLink" value="/deleteForm">
                    <c:param name="cxid" value="${cx.id}"/>
                </c:url>

                <tr>
                    <td>${cx.firstName}</td>
                    <td>${cx.lastName}</td>
                    <td>${cx.city}</td>

                    <td>
                        <a href="${updateLink}">UpdateInfo</a>
                    </td>

                    <td>
                        <a href="${deleteLink}"
                           onclick="return confirm('Are you sure you want to delete this customer?');">
                           DeleteInfo
                        </a>
                    </td>
                </tr>

            </c:forEach>

        </table>

    </div>
</div>

</body>
</html>