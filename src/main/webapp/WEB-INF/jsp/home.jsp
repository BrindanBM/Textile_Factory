<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Venkateshwara Silks · Handwoven Silk Sarees</title>
    <meta name="description" content="Venkateshwara Silks: silk sarees woven on our own looms, from yarn to finished drape.">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,500;0,600;0,700;1,500&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${ctx}/css/home.css">
</head>
<body>

<%-- ================= header ================= --%>
<header class="site-header">
    <div class="header-inner">
        <a class="logo" href="${ctx}/">
            <span class="logo-mark" aria-hidden="true">
                <svg viewBox="0 0 40 40" width="40" height="40">
                    <circle cx="20" cy="20" r="18" fill="none" stroke="currentColor" stroke-width="1.5"/>
                    <path d="M20 6c4 6 4 10 0 14-4-4-4-8 0-14zM20 34c-4-6-4-10 0-14 4 4 4 8 0 14zM6 20c6-4 10-4 14 0-4 4-8 4-14 0zM34 20c-6 4-10 4-14 0 4-4 8-4 14 0z" fill="currentColor" opacity=".9"/>
                </svg>
            </span>
            <span class="logo-text">
                <span class="logo-name">Venkateshwara</span>
                <span class="logo-sub">Silks</span>
            </span>
        </a>

        <nav class="main-nav" aria-label="Main">
            <a href="#about">About</a>
            <a href="#collections">Collections</a>
            <a href="#craft">Our Craft</a>
            <a href="#contact">Contact</a>
        </nav>

        <c:choose>
            <c:when test="${pageContext.request.userPrincipal != null}">
                <a class="btn-login" href="${ctx}/factory">
                    <svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/></svg>
                    Dashboard
                </a>
            </c:when>
            <c:otherwise>
                <a class="btn-login" href="${ctx}/login">
                    <svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><path d="M10 17l5-5-5-5"/><path d="M15 12H3"/></svg>
                    Login
                </a>
            </c:otherwise>
        </c:choose>
    </div>
</header>

<%-- ================= hero ================= --%>
<section class="hero" id="top">
    <div class="hero-weave" aria-hidden="true"></div>
    <div class="hero-glow" aria-hidden="true"></div>

    <div class="hero-inner">
        <div class="hero-copy reveal">
            <p class="eyebrow"><span class="eyebrow-line"></span>Weavers of fine silk</p>
            <h1>Woven with <em>tradition</em>,<br>draped in <em>grace</em>.</h1>
            <p class="lead">
                At Venkateshwara Silks, every saree begins as a single thread on our own looms
                and leaves as an heirloom: rich silk, true colours and zari borders made to be
                worn for generations.
            </p>
            <div class="hero-actions">
                <a href="#collections" class="btn btn-gold">Explore collections</a>
                <a href="#contact" class="btn btn-ghost">Visit us</a>
            </div>
        </div>

        <%-- saree drape illustration: flowing silk body with a zari border and pallu --%>
        <div class="hero-art reveal" aria-hidden="true">
            <div class="art-ring"></div>
            <svg class="drape" viewBox="0 0 400 480">
                <defs>
                    <linearGradient id="silk" x1="0" y1="0" x2="1" y2="1">
                        <stop offset="0" stop-color="#b3123b"/>
                        <stop offset=".45" stop-color="#7d0a2a"/>
                        <stop offset=".7" stop-color="#a3123a"/>
                        <stop offset="1" stop-color="#4e0618"/>
                    </linearGradient>
                    <linearGradient id="zari" x1="0" y1="0" x2="1" y2="0">
                        <stop offset="0" stop-color="#8a6420"/>
                        <stop offset=".3" stop-color="#f4d58d"/>
                        <stop offset=".55" stop-color="#c9973b"/>
                        <stop offset=".8" stop-color="#fbe7b0"/>
                        <stop offset="1" stop-color="#8a6420"/>
                    </linearGradient>
                    <linearGradient id="sheen" x1="0" y1="0" x2="1" y2="0">
                        <stop offset="0" stop-color="#fff" stop-opacity="0"/>
                        <stop offset=".5" stop-color="#fff" stop-opacity=".22"/>
                        <stop offset="1" stop-color="#fff" stop-opacity="0"/>
                    </linearGradient>
                    <pattern id="buta" width="36" height="36" patternUnits="userSpaceOnUse">
                        <path d="M18 9c3 4 3 7 0 10-3-3-3-6 0-10z" fill="#f4d58d" opacity=".55"/>
                        <circle cx="0" cy="27" r="1.6" fill="#f4d58d" opacity=".45"/>
                        <circle cx="36" cy="27" r="1.6" fill="#f4d58d" opacity=".45"/>
                    </pattern>
                    <clipPath id="body-clip">
                        <path d="M60 40 C140 20 260 20 340 40 C330 160 360 300 330 460 L70 460 C40 300 70 160 60 40Z"/>
                    </clipPath>
                </defs>

                <%-- main fabric --%>
                <path d="M60 40 C140 20 260 20 340 40 C330 160 360 300 330 460 L70 460 C40 300 70 160 60 40Z" fill="url(#silk)"/>
                <g clip-path="url(#body-clip)">
                    <rect width="400" height="480" fill="url(#buta)"/>
                    <%-- soft folds --%>
                    <path d="M130 30 C150 180 110 320 140 470" stroke="#3a0412" stroke-width="22" opacity=".25" fill="none"/>
                    <path d="M250 30 C230 180 280 320 250 470" stroke="#3a0412" stroke-width="18" opacity=".22" fill="none"/>
                    <rect class="sheen" x="-200" y="0" width="160" height="480" fill="url(#sheen)" transform="skewX(-18)"/>
                </g>
                <%-- zari border along the bottom --%>
                <path d="M70 410 C160 425 250 425 332 410 L330 460 L70 460Z" fill="url(#zari)"/>
                <path d="M72 418 C160 432 250 432 331 418" stroke="#7d0a2a" stroke-width="2" fill="none" stroke-dasharray="2 6"/>
                <path d="M70 446 C160 456 250 456 331 446" stroke="#7d0a2a" stroke-width="1.5" fill="none" opacity=".6"/>
                <%-- pallu flowing over the shoulder --%>
                <path d="M300 34 C360 60 390 140 370 240 C360 290 330 330 300 350 C320 280 318 170 300 34Z" fill="url(#zari)" opacity=".95"/>
                <path d="M312 70 C350 110 360 190 340 270" stroke="#7d0a2a" stroke-width="2" fill="none" stroke-dasharray="3 7"/>
                <%-- top border --%>
                <path d="M60 40 C140 20 260 20 340 40 L338 56 C260 38 140 38 62 56Z" fill="url(#zari)"/>
            </svg>

            <div class="float-card fc-1">
                <span class="fc-icon">&#10022;</span>
                <div><strong>Pure silk</strong><span>Rich, lustrous weave</span></div>
            </div>
            <div class="float-card fc-2">
                <span class="fc-icon">&#9672;</span>
                <div><strong>Zari borders</strong><span>Woven, not printed</span></div>
            </div>
        </div>
    </div>

    <a href="#about" class="scroll-cue" aria-label="Scroll down"><span></span></a>
</section>

<%-- zari divider strip --%>
<div class="zari-strip" aria-hidden="true"></div>

<%-- ================= about ================= --%>
<section class="section about" id="about">
    <div class="container about-grid">
        <div class="about-visual reveal" aria-hidden="true">
            <div class="loom-card">
                <svg viewBox="0 0 300 300">
                    <defs>
                        <linearGradient id="warp" gradientUnits="userSpaceOnUse" x1="0" y1="44" x2="0" y2="256">
                            <stop offset="0" stop-color="#f4d58d"/>
                            <stop offset="1" stop-color="#c9973b"/>
                        </linearGradient>
                    </defs>
                    <rect x="30" y="30" width="240" height="14" rx="4" fill="#5a3a1a"/>
                    <rect x="30" y="256" width="240" height="14" rx="4" fill="#5a3a1a"/>
                    <g stroke="url(#warp)" stroke-width="2.4">
                        <line x1="50" y1="44" x2="50" y2="256"/><line x1="66" y1="44" x2="66" y2="256"/>
                        <line x1="82" y1="44" x2="82" y2="256"/><line x1="98" y1="44" x2="98" y2="256"/>
                        <line x1="114" y1="44" x2="114" y2="256"/><line x1="130" y1="44" x2="130" y2="256"/>
                        <line x1="146" y1="44" x2="146" y2="256"/><line x1="162" y1="44" x2="162" y2="256"/>
                        <line x1="178" y1="44" x2="178" y2="256"/><line x1="194" y1="44" x2="194" y2="256"/>
                        <line x1="210" y1="44" x2="210" y2="256"/><line x1="226" y1="44" x2="226" y2="256"/>
                        <line x1="242" y1="44" x2="242" y2="256"/><line x1="258" y1="44" x2="250" y2="256"/>
                    </g>
                    <%-- woven cloth growing up from the bottom --%>
                    <g class="woven">
                        <rect x="44" y="170" width="212" height="86" fill="#8e0e33"/>
                        <g stroke="#b3123b" stroke-width="3" opacity=".8">
                            <line x1="44" y1="178" x2="256" y2="178"/><line x1="44" y1="190" x2="256" y2="190"/>
                            <line x1="44" y1="202" x2="256" y2="202"/><line x1="44" y1="214" x2="256" y2="214"/>
                        </g>
                        <rect x="44" y="228" width="212" height="16" fill="#e0b558"/>
                    </g>
                    <%-- shuttle --%>
                    <g class="shuttle">
                        <path d="M30 160 L60 152 L120 152 L150 160 L120 168 L60 168Z" fill="#7a4a1e"/>
                        <line x1="150" y1="160" x2="300" y2="160" stroke="#f4d58d" stroke-width="1.5"/>
                    </g>
                </svg>
            </div>
            <div class="about-badge">
                <span class="badge-big">Loom</span>
                <span class="badge-small">to wardrobe</span>
            </div>
        </div>

        <div class="about-copy reveal">
            <p class="eyebrow"><span class="eyebrow-line"></span>Our story</p>
            <h2>A family of weavers, <em>a legacy of silk.</em></h2>
            <p>
                Venkateshwara Silks is a weaving house built around the loom. We run our own looms
                and work closely with skilled weavers, so we watch over every saree from the first
                warp thread to the final fold.
            </p>
            <p>
                Owning the whole process means honest quality and fair prices, whether you are
                choosing a bridal silk for the most important day of your life or a graceful
                drape for every day.
            </p>
            <ul class="ticks">
                <li>Woven in-house on our own looms</li>
                <li>Every saree checked by hand before it leaves</li>
                <li>Retail and wholesale orders welcome</li>
            </ul>
        </div>
    </div>
</section>

<%-- ================= collections ================= --%>
<section class="section collections" id="collections">
    <div class="container">
        <div class="section-head reveal">
            <p class="eyebrow center"><span class="eyebrow-line"></span>Collections<span class="eyebrow-line"></span></p>
            <h2>Silks for every <em>celebration</em></h2>
            <p class="section-lead">From bridal heirlooms to graceful everyday drapes, each piece is woven with care.</p>
        </div>

        <div class="cards">
            <article class="product reveal">
                <div class="swatch sw-bridal"><span class="swatch-border"></span></div>
                <div class="product-body">
                    <h3>Bridal Silks</h3>
                    <p>Heavy zari, rich temple borders and deep wedding colours, made for the big day.</p>
                </div>
            </article>
            <article class="product reveal">
                <div class="swatch sw-soft"><span class="swatch-border"></span></div>
                <div class="product-body">
                    <h3>Soft Silks</h3>
                    <p>Light, fluid and easy to drape, with elegance you can wear from morning to night.</p>
                </div>
            </article>
            <article class="product reveal">
                <div class="swatch sw-festive"><span class="swatch-border"></span></div>
                <div class="product-body">
                    <h3>Festive Wear</h3>
                    <p>Bright hues and woven motifs for festivals, functions and family gatherings.</p>
                </div>
            </article>
            <article class="product reveal">
                <div class="swatch sw-custom"><span class="swatch-border"></span></div>
                <div class="product-body">
                    <h3>Custom Designs</h3>
                    <p>Your colours, your motifs, woven to order on our looms for you or your store.</p>
                </div>
            </article>
        </div>
    </div>
</section>

<%-- ================= craft / process ================= --%>
<section class="section craft" id="craft">
    <div class="craft-weave" aria-hidden="true"></div>
    <div class="container">
        <div class="section-head light reveal">
            <p class="eyebrow center"><span class="eyebrow-line"></span>Our craft<span class="eyebrow-line"></span></p>
            <h2>From thread to <em>treasure</em></h2>
            <p class="section-lead">Every saree passes through skilled hands at each stage of its making.</p>
        </div>

        <ol class="steps">
            <li class="step reveal">
                <span class="step-no">01</span>
                <h3>Yarn &amp; dyeing</h3>
                <p>Quality silk yarn is chosen and dyed into rich, lasting colours.</p>
            </li>
            <li class="step reveal">
                <span class="step-no">02</span>
                <h3>Design</h3>
                <p>Motifs and borders are planned and set up for the loom.</p>
            </li>
            <li class="step reveal">
                <span class="step-no">03</span>
                <h3>Weaving</h3>
                <p>Our weavers bring body, border and pallu to life, thread by thread.</p>
            </li>
            <li class="step reveal">
                <span class="step-no">04</span>
                <h3>Finishing</h3>
                <p>Each saree is inspected, finished and folded with care.</p>
            </li>
        </ol>
    </div>
</section>

<%-- ================= why us ================= --%>
<section class="section why">
    <div class="container why-grid">
        <div class="why-item reveal">
            <div class="why-icon">
                <svg viewBox="0 0 24 24" width="26" height="26" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><path d="M12 2l3 6.5 7 1-5 4.8 1.2 7L12 18l-6.2 3.3L7 14.3 2 9.5l7-1z"/></svg>
            </div>
            <h3>Genuine quality</h3>
            <p>Honest materials and careful weaving, so what you see is what you get.</p>
        </div>
        <div class="why-item reveal">
            <div class="why-icon">
                <svg viewBox="0 0 24 24" width="26" height="26" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><path d="M3 21V8l9-5 9 5v13"/><path d="M9 21v-7h6v7"/></svg>
            </div>
            <h3>Direct from the looms</h3>
            <p>No middlemen between you and the weaver, so you get fair, transparent prices.</p>
        </div>
        <div class="why-item reveal">
            <div class="why-icon">
                <svg viewBox="0 0 24 24" width="26" height="26" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><path d="M8 12.5l2.5 2.5L16 9.5"/></svg>
            </div>
            <h3>Made to last</h3>
            <p>Sarees woven to be treasured, worn and passed down for years.</p>
        </div>
        <div class="why-item reveal">
            <div class="why-icon">
                <svg viewBox="0 0 24 24" width="26" height="26" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><path d="M3 7h18M3 12h18M3 17h18"/><path d="M7 3v18M17 3v18"/></svg>
            </div>
            <h3>Wholesale ready</h3>
            <p>Steady production for retailers and boutiques, with designs on request.</p>
        </div>
    </div>
</section>

<%-- ================= contact / CTA ================= --%>
<section class="section contact" id="contact">
    <div class="container">
        <div class="cta-card reveal">
            <div class="cta-pattern" aria-hidden="true"></div>
            <div class="cta-copy">
                <p class="eyebrow light"><span class="eyebrow-line"></span>Visit us</p>
                <h2>Come feel the silk <em>for yourself.</em></h2>
                <p>
                    Visit our weaving house to see the looms at work and browse the latest collection,
                    or get in touch for bulk and custom orders.
                </p>
            </div>
            <div class="cta-actions">
                <a class="btn btn-gold" href="https://share.google/kLnru3WHv5Z7R6mIr" target="_blank" rel="noopener">
                    <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 22s7-6.2 7-12a7 7 0 0 0-14 0c0 5.8 7 12 7 12z"/><circle cx="12" cy="10" r="2.5"/></svg>
                    Find us on Google
                </a>
                <%-- TODO: replace with the firm's real phone number, e.g. href="tel:+91XXXXXXXXXX" --%>
                <a class="btn btn-ghost light" href="#top">Back to top</a>
            </div>
        </div>
    </div>
</section>

<%-- ================= footer ================= --%>
<footer class="site-footer">
    <div class="container footer-inner">
        <div class="footer-brand">
            <span class="logo-name">Venkateshwara</span> <span class="logo-sub">Silks</span>
            <p>Handwoven silk sarees, from our looms to you.</p>
        </div>
        <nav class="footer-nav" aria-label="Footer">
            <a href="#about">About</a>
            <a href="#collections">Collections</a>
            <a href="#craft">Our Craft</a>
            <a href="#contact">Contact</a>
            <a href="${ctx}/login">Staff login</a>
        </nav>
    </div>
    <div class="container footer-bottom">
        &copy; <span id="year">2026</span> Venkateshwara Silks. All rights reserved.
    </div>
</footer>

<script>
    // solid header once the page is scrolled
    (function () {
        var header = document.querySelector('.site-header');
        function onScroll() { header.classList.toggle('scrolled', window.scrollY > 20); }
        window.addEventListener('scroll', onScroll, { passive: true });
        onScroll();
    })();

    // fade sections in as they come into view
    (function () {
        var items = document.querySelectorAll('.reveal');
        if (!('IntersectionObserver' in window)) {
            items.forEach(function (el) { el.classList.add('visible'); });
            return;
        }
        var io = new IntersectionObserver(function (entries) {
            entries.forEach(function (e) {
                if (e.isIntersecting) { e.target.classList.add('visible'); io.unobserve(e.target); }
            });
        }, { threshold: 0.15 });
        items.forEach(function (el) { io.observe(el); });
    })();

    document.getElementById('year').textContent = new Date().getFullYear();
</script>
</body>
</html>
