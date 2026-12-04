<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- the factory dashboard has no menu item of its own: the logo leads here --%>
<c:set var="activeNav" value="factory"/>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Factory · Venkateshwara Silks</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@500;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${ctx}/css/app.css">
</head>
<body>
<%@ include file="/WEB-INF/jsp/common/header.jspf" %>

<main class="container">

    <%-- ===== welcome banner ===== --%>
    <section class="welcome">
        <div class="welcome-weave" aria-hidden="true"></div>
        <div class="welcome-copy">
            <p class="welcome-date"><c:out value="${today}"/></p>
            <h1><span id="greeting">Welcome</span>, <em><c:out value="${pageContext.request.userPrincipal.name}"/></em></h1>
            <p class="welcome-sub">Here is how the factory floor looks today.</p>
            <div class="welcome-actions">
                <a class="btn btn-primary" href="${ctx}/looms">View looms</a>
                <a class="btn btn-outline-light" href="${ctx}/looms/add">+ Add loom</a>
            </div>
        </div>
        <div class="today-card">
            <span class="today-label">Sarees woven today</span>
            <span class="today-value">${todaySarees}</span>
            <span class="today-foot">across ${loomCount} ${loomCount == 1 ? 'loom' : 'looms'}</span>
        </div>
    </section>

    <%-- ===== key numbers ===== --%>
    <section class="kpis">
        <a class="kpi" href="${ctx}/looms">
            <span class="kpi-icon">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"><path d="M3 4h18M3 20h18M6 4v16M10 4v16M14 4v16M18 4v16"/><path d="M3 12h18"/></svg>
            </span>
            <span class="kpi-text"><span class="kpi-value">${loomCount}</span><span class="kpi-label">Looms</span></span>
            <span class="kpi-arrow" aria-hidden="true">&rarr;</span>
        </a>
        <div class="kpi">
            <span class="kpi-icon">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><circle cx="9" cy="8" r="3.5"/><path d="M2.5 20c.8-3.5 3.4-5.5 6.5-5.5s5.7 2 6.5 5.5"/><circle cx="17" cy="9" r="2.5"/><path d="M17 14c2.3 0 4 1.5 4.6 4"/></svg>
            </span>
            <span class="kpi-text"><span class="kpi-value">${weaverCount}</span><span class="kpi-label">Weavers</span></span>
        </div>
        <div class="kpi">
            <span class="kpi-icon">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"><ellipse cx="12" cy="5" rx="6" ry="2"/><path d="M6 5v14c0 1.1 2.7 2 6 2s6-.9 6-2V5"/><path d="M6 9.5c2 1 10 1 12 0M6 14c2 1 10 1 12 0"/></svg>
            </span>
            <span class="kpi-text"><span class="kpi-value">${windingCount}</span><span class="kpi-label">Winding staff</span></span>
        </div>
        <div class="kpi">
            <span class="kpi-icon">
                <svg viewBox="0 0 24 24" width="22" height="22" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3c3 4 3 7 0 10-3-3-3-6 0-10z"/><path d="M12 21c-3-4-3-7 0-10 3 3 3 6 0 10z" opacity=".6"/></svg>
            </span>
            <span class="kpi-text"><span class="kpi-value">${designCount}</span><span class="kpi-label">Designs</span></span>
        </div>
    </section>

    <%-- ===== stock + loom floor ===== --%>
    <section class="dash-grid">
        <div class="card panel">
            <div class="panel-head">
                <div>
                    <h2>Saree stock</h2>
                    <p>Finished sarees in hand, by design.</p>
                </div>
                <div class="panel-total">
                    <span class="panel-total-value">${totalStock}</span>
                    <span class="panel-total-label">in stock</span>
                </div>
            </div>

            <c:choose>
                <c:when test="${empty stock}">
                    <div class="empty"><p>No saree stock recorded yet.</p></div>
                </c:when>
                <c:otherwise>
                    <ul class="stock-list">
                        <c:forEach var="s" items="${stock}">
                            <li class="stock-row">
                                <div class="stock-meta">
                                    <span class="stock-name"><c:out value="${s.designName}"/></span>
                                    <span class="stock-count">${s.sareeCount}</span>
                                </div>
                                <div class="stock-track">
                                    <span class="stock-bar" style="width: ${maxStock > 0 ? s.sareeCount * 100 / maxStock : 0}%"></span>
                                </div>
                            </li>
                        </c:forEach>
                    </ul>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="side">
            <%-- daily production form: saving it also adds the sarees to stock --%>
            <div class="card daily-card" id="daily">
                <div class="daily-head">
                    <span class="daily-icon" aria-hidden="true">
                        <svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M12 5v14M5 12h14"/></svg>
                    </span>
                    <div>
                        <h2>Add daily production</h2>
                        <p>Sarees woven on a loom; added to stock.</p>
                    </div>
                </div>

                <c:if test="${not empty dailySuccess}"><div class="msg msg-success"><c:out value="${dailySuccess}"/></div></c:if>
                <c:if test="${not empty dailyError}"><div class="msg msg-error"><c:out value="${dailyError}"/></div></c:if>

                <c:choose>
                    <c:when test="${empty looms}">
                        <p class="daily-empty">Add a loom first, then record its production here.</p>
                        <a class="btn btn-primary btn-block" href="${ctx}/looms/add">+ Add loom</a>
                    </c:when>
                    <c:otherwise>
                        <form method="post" action="${ctx}/factory/daily">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                            <div class="field">
                                <label for="loomId">Loom</label>
                                <select id="loomId" name="loomId" required>
                                    <option value="">-- Select loom --</option>
                                    <c:forEach var="loom" items="${looms}">
                                        <option value="${loom.loomId}" ${loom.loomId == formLoomId ? 'selected' : ''}>Loom ${loom.loomId} · <c:out value="${loom.userName}"/> · <c:out value="${loom.designName}"/></option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="field-row">
                                <div class="field">
                                    <label for="dataDate">Date</label>
                                    <input type="date" id="dataDate" name="dataDate" max="${todayIso}"
                                           value="${empty formDate ? todayIso : formDate}" required>
                                </div>
                                <div class="field">
                                    <label for="sareeCount">Saree count</label>
                                    <input type="number" id="sareeCount" name="sareeCount" min="1" step="1"
                                           value="${formCount}" placeholder="0" required>
                                </div>
                            </div>
                            <button type="submit" class="btn btn-primary btn-block">Save entry</button>
                        </form>
                    </c:otherwise>
                </c:choose>
            </div>

            <a class="card floor-card" href="${ctx}/looms">
                <div class="floor-art" aria-hidden="true">
                    <svg viewBox="0 0 220 120">
                        <rect x="20" y="10" width="180" height="8" rx="3" fill="#f4d58d" opacity=".9"/>
                        <rect x="20" y="102" width="180" height="8" rx="3" fill="#f4d58d" opacity=".9"/>
                        <g stroke="#f4d58d" stroke-width="1.6" opacity=".75">
                            <line x1="34" y1="18" x2="34" y2="102"/><line x1="48" y1="18" x2="48" y2="102"/>
                            <line x1="62" y1="18" x2="62" y2="102"/><line x1="76" y1="18" x2="76" y2="102"/>
                            <line x1="90" y1="18" x2="90" y2="102"/><line x1="104" y1="18" x2="104" y2="102"/>
                            <line x1="118" y1="18" x2="118" y2="102"/><line x1="132" y1="18" x2="132" y2="102"/>
                            <line x1="146" y1="18" x2="146" y2="102"/><line x1="160" y1="18" x2="160" y2="102"/>
                            <line x1="174" y1="18" x2="174" y2="102"/><line x1="188" y1="18" x2="188" y2="102"/>
                        </g>
                        <rect class="floor-cloth" x="26" y="66" width="168" height="36" fill="#b3123b"/>
                        <rect x="26" y="90" width="168" height="6" fill="#f4d58d"/>
                        <path class="floor-shuttle" d="M10 58 L28 53 L62 53 L80 58 L62 63 L28 63Z" fill="#fbe7b0"/>
                    </svg>
                </div>
                <div class="floor-body">
                    <h2>Loom floor</h2>
                    <p>${loomCount} looms run by ${weaverCount} weavers.</p>
                    <span class="floor-link">Open looms &rarr;</span>
                </div>
            </a>

            <div class="card team-card">
                <h2>Team</h2>
                <ul class="team-list">
                    <li><span>Everyone</span><strong>${workerCount}</strong></li>
                    <li><span>Weavers</span><strong>${weaverCount}</strong></li>
                    <li><span>Winding</span><strong>${windingCount}</strong></li>
                </ul>
            </div>
        </div>
    </section>
</main>

<script>
    // greeting by the visitor's own clock
    (function () {
        var h = new Date().getHours();
        document.getElementById('greeting').textContent =
            h < 12 ? 'Good morning' : h < 17 ? 'Good afternoon' : 'Good evening';
    })();
</script>
</body>
</html>
