<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="activeNav" value="looms"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Looms · Venkateshwara Silks</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@500;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css">
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/header.jspf" %>

<main class="container">
    <div class="page-head">
        <div>
            <h1>Looms</h1>
            <p>Every loom with its weaver, design and rate per saree.</p>
        </div>
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/looms/add">+ Add Loom</a>
    </div>

    <c:if test="${not empty success}"><div class="msg msg-success"><c:out value="${success}"/></div></c:if>

    <section class="stats">
        <div class="stat"><div class="stat-label">Total looms</div><div class="stat-value">${looms.size()}</div></div>
        <div class="stat"><div class="stat-label">Weavers</div><div class="stat-value">${weaverCount}</div></div>
        <div class="stat"><div class="stat-label">Designs in use</div><div class="stat-value">${designCount}</div></div>
    </section>

    <div class="card">
        <c:choose>
            <c:when test="${empty looms}">
                <div class="empty">
                    <p>No looms added yet.</p>
                    <a class="btn btn-primary" href="${pageContext.request.contextPath}/looms/add">Add the first loom</a>
                </div>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                    <tr>
                        <th>Loom No.</th>
                        <th>User Name</th>
                        <th>Design Name</th>
                        <th class="num">Per Saree Rate</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="loom" items="${looms}">
                        <tr>
                            <td><span class="loom-no">${loom.loomId}</span></td>
                            <td><c:out value="${loom.userName}"/></td>
                            <td><c:out value="${loom.designName}"/></td>
                            <td class="num">&#8377; ${loom.perSareeRate}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</main>
</body>
</html>
