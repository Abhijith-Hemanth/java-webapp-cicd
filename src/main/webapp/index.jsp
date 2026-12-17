<%-- Main landing page for the CI/CD demo. All visual styling lives in css/style.css. --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="A Java web application demonstrating a modern CI/CD pipeline.">
    <title>Java Web Application | CI/CD Pipeline Demo</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <main class="page-shell">
        <header class="topbar">
            <a class="brand" href="${pageContext.request.contextPath}/" aria-label="Java Web Application home">
                <span class="brand-mark" aria-hidden="true">J</span>
                <span>Java Web Application</span>
            </a>
            <span class="topbar-label">PORTFOLIO PROJECT</span>
        </header>

        <section class="hero" aria-labelledby="page-title">
            <div class="hero-copy">
                <p class="eyebrow"><span class="eyebrow-line"></span> BUILT FOR THE CLOUD</p>
                <h1 id="page-title">Java Web<br><span>Application</span></h1>
                <p class="subtitle">CI/CD Pipeline Demo</p>
                <p class="intro">A simple, reliable web application built to showcase a modern delivery pipeline — from source code to production.</p>
                <div class="status" role="status">
                    <span class="status-dot" aria-hidden="true"></span>
                    Deployment  is Successful !
                </div>
            </div>

            <div class="hero-art" aria-hidden="true">
                <div class="orbit orbit-one"></div>
                <div class="orbit orbit-two"></div>
                <div class="glow"></div>
                <div class="code-card">
                    <div class="code-card-top"><span></span><span></span><span></span><b>pipeline.yml</b></div>
                    <div class="code-lines">
                        <p><i>01</i><span class="code-key">name:</span> <span class="code-value">Build &amp; Deploy</span></p>
                        <p><i>02</i><span class="code-key">on:</span> <span class="code-value">push</span></p>
                        <p><i>03</i><span class="code-muted">  # ship with confidence</span></p>
                        <p><i>04</i><span class="code-key">status:</span> <span class="code-success">✓ passing</span></p>
                    </div>
                    <div class="card-check">✓</div>
                </div>
                <div class="floating-chip chip-top">☁ <span>Cloud ready</span></div>
                <div class="floating-chip chip-bottom"><span class="mini-pulse"></span> Pipeline active</div>
            </div>
        </section>

        <section class="stack-section" aria-labelledby="stack-title">
            <div class="section-heading">
                <div>
                    <p class="eyebrow">THE TOOLKIT</p>
                    <h2 id="stack-title">Powered by the right tools.</h2>
                </div>
                <p class="section-note">A dependable stack for building,<br>shipping, and running web apps.</p>
            </div>
            <div class="tech-grid">
                <article class="tech-card"><span class="check-icon" aria-hidden="true">✓</span><span class="tech-name">Java</span><span class="tech-detail">Application runtime</span></article>
                <article class="tech-card"><span class="check-icon" aria-hidden="true">✓</span><span class="tech-name">Maven</span><span class="tech-detail">Build automation</span></article>
                <article class="tech-card"><span class="check-icon" aria-hidden="true">✓</span><span class="tech-name">Docker</span><span class="tech-detail">Container platform</span></article>
                <article class="tech-card"><span class="check-icon" aria-hidden="true">✓</span><span class="tech-name">Jenkins</span><span class="tech-detail">Continuous integration</span></article>
                <article class="tech-card"><span class="check-icon" aria-hidden="true">✓</span><span class="tech-name">GitHub</span><span class="tech-detail">Source control</span></article>
                <article class="tech-card"><span class="check-icon" aria-hidden="true">✓</span><span class="tech-name">AWS EC2</span><span class="tech-detail">Cloud deployment</span></article>
            </div>
        </section>

        <footer class="footer">
            <span class="footer-brand"><span class="footer-mark">J</span> Java Web Application</span>
            <span>Created by Abhijith Hemanth</span>
            <span class="footer-year">CI/CD DEMO · 2026</span>
        </footer>
    </main>
</body>
</html>
