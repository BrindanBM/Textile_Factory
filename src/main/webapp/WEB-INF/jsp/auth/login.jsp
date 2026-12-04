<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sign in · Venkateshwara Silks</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@500;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app.css">
</head>
<body class="login-page">
<main class="login-wrap">
    <a class="login-brand" href="${pageContext.request.contextPath}/">
        <span class="brand-mark" aria-hidden="true">
                <svg viewBox="0 0 40 40" width="48" height="48">
                    <circle cx="20" cy="20" r="18" fill="none" stroke="currentColor" stroke-width="1.5"/>
                    <path d="M20 6c4 6 4 10 0 14-4-4-4-8 0-14zM20 34c-4-6-4-10 0-14 4 4 4 8 0 14zM6 20c6-4 10-4 14 0-4 4-8 4-14 0zM34 20c-6 4-10 4-14 0 4-4 8-4 14 0z" fill="currentColor" opacity=".9"/>
                </svg>
        </span>
        <span class="brand-text">
            <span class="brand-name">Venkateshwara</span>
            <span class="brand-sub">Silks</span>
        </span>
    </a>

    <div class="card login-card">
        <h1>Welcome back</h1>
        <p class="login-sub">Sign in to manage looms, weavers and saree stock.</p>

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

    <div class="login-foot">
        <a class="back-home" href="${pageContext.request.contextPath}/">&larr; Back to home</a>
    </div>
</main>
</body>
</html>
