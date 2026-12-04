<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="activeNav" value="looms"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Add Loom · Venkateshwara Silks</title>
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
            <h1>Add Loom</h1>
            <p>Assign a weaver and a design to a new loom.</p>
        </div>
    </div>

    <c:if test="${not empty error}"><div class="msg msg-error"><c:out value="${error}"/></div></c:if>

    <div class="card form-card">
        <form method="post" action="${pageContext.request.contextPath}/looms/add">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
            <div class="field">
                <label for="loomId">Loom No.</label>
                <input type="number" id="loomId" name="loomId" min="1" step="1" value="${loomId}"
                       placeholder="Number on the loom tag" required autofocus>
            </div>

            <div class="field">
                <label for="userId">User</label>
                <select id="userId" name="userId" required>
                    <option value="">-- Select user --</option>
                    <c:forEach var="user" items="${users}">
                        <option value="${user.userId}" ${user.userId == userId ? 'selected' : ''}><c:out value="${user.userName}"/></option>
                    </c:forEach>
                </select>
            </div>

            <div class="field">
                <label for="designId">Design</label>
                <select id="designId" name="designId" required>
                    <option value="">-- Select design --</option>
                    <c:forEach var="design" items="${designs}">
                        <option value="${design.designId}" ${design.designId == designId ? 'selected' : ''}><c:out value="${design.designName}"/></option>
                    </c:forEach>
                </select>
            </div>

            <div class="field">
                <label for="perSareeRate">Per Saree Rate (&#8377;)</label>
                <input type="number" id="perSareeRate" name="perSareeRate" min="1" step="1" value="${perSareeRate}" required>
            </div>

            <div class="form-actions">
                <a class="btn btn-secondary" href="${pageContext.request.contextPath}/looms">Cancel</a>
                <button type="submit" class="btn btn-primary">Add Loom</button>
            </div>
        </form>
    </div>
</main>
</body>
</html>
