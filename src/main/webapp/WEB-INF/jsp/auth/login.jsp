<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sign in · Textile Factory</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css">
</head>
<body class="login-page">
<main class="login-wrap">
    <div class="login-brand">
        <span class="brand-mark">
            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2" stroke-linecap="round">
                <path d="M5 3v18M10 3v18M14 3v18M19 3v18"/><path d="M2 12h20"/>
            </svg>
        </span>
        Textile Factory
    </div>

    <div class="card login-card">
        <h1>Sign in</h1>

        <c:if test="${param.error != null}"><div class="msg msg-error">Wrong user name or password.</div></c:if>
        <c:if test="${param.logout != null}"><div class="msg msg-success">You have been signed out.</div></c:if>

        <form method="post" action="${pageContext.request.contextPath}/login">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
            <div class="field">
                <label for="username">User name</label>
                <input type="text" id="username" name="username" autocomplete="username" required autofocus>
            </div>
            <div class="field">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" autocomplete="current-password" required>
            </div>
            <button type="submit" class="btn btn-primary btn-block">Sign in</button>
        </form>
    </div>
</main>
</body>
</html>
