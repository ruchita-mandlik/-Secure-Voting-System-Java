<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>VoteSecure – Online Voting System</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
  <a href="${pageContext.request.contextPath}/" class="brand">
    <div class="brand-icon">🗳️</div> Online Voting System
  </a>
  <div class="nav-links">
    <a href="${pageContext.request.contextPath}/" class="active">Home</a>
    <a href="${pageContext.request.contextPath}/login">Login</a>
    <a href="${pageContext.request.contextPath}/register">Register</a>
  </div>
  <div class="nav-right">
    <a href="${pageContext.request.contextPath}/login"  class="btn btn-outline btn-sm">Login</a>
    <a href="${pageContext.request.contextPath}/register" class="btn btn-primary btn-sm">Register</a>
  </div>
</nav>

<section class="hero">
  <div class="hero-badge"><div class="pulse-dot"></div> LIVE &amp; SECURE PLATFORM</div>
  <h1>Welcome to the Online Voting System</h1>
  <p>Secure, Transparent, and Reliable Digital Voting Platform. Cast your vote safely from anywhere, anytime.</p>
  <div class="hero-btns">
    <a href="${pageContext.request.contextPath}/register" class="btn-hero-white">🗳️ Get Started</a>
    <a href="${pageContext.request.contextPath}/login"    class="btn-hero-ghost">🔑 Login Now</a>
  </div>
</section>

<section class="section" style="background:#fff">
  <div class="container">
    <p class="sec-label">Why Choose Us</p>
    <h2>Why Choose VoteSecure?</h2>
    <p class="sec-sub">Everything you need for a fair and transparent election</p>
    <div class="feat-grid">
      <div class="feat-card c1"><div class="feat-icon">🔐</div><h3>Secure Authentication</h3><p>Password-protected accounts. Your credentials are always protected.</p></div>
      <div class="feat-card c2"><div class="feat-icon">✅</div><h3>One Person One Vote</h3><p>Database-level enforcement ensures every voter can only vote once.</p></div>
      <div class="feat-card c3"><div class="feat-icon">📊</div><h3>Real-time Results</h3><p>Live vote counting with transparent results published after polls close.</p></div>
      <div class="feat-card c4"><div class="feat-icon">🎯</div><h3>100% Transparent</h3><p>Every election is managed with full accountability and audit trails.</p></div>
    </div>
  </div>
</section>

<section class="section" style="background:var(--light)">
  <div class="container" style="max-width:860px">
    <div class="how-card">
      <h2>How It Works</h2>
      <div class="how-grid">
        <div class="how-item"><div class="how-num">1. Register</div><p class="how-text">Create your voter account with valid credentials. Login is available immediately — no waiting required.</p></div>
        <div class="how-item"><div class="how-num">2. Login</div><p class="how-text">Access your dashboard with secure authentication using your email and password.</p></div>
        <div class="how-item"><div class="how-num">3. Vote</div><p class="how-text">Cast your vote in active elections. Your ballot is locked permanently.</p></div>
        <div class="how-item"><div class="how-num">4. View Results</div><p class="how-text">Check results after election completion. Fully transparent vote counts for every candidate.</p></div>
      </div>
    </div>
  </div>
</section>

<section class="section" style="background:var(--light);padding-top:0">
  <div class="container" style="max-width:860px">
    <div class="feat-list-card">
      <h3>Features</h3>
      <div class="feat-item"><div class="feat-check">✓</div><span>Role-based access control (Voter, Candidate &amp; Admin)</span></div>
      <div class="feat-item"><div class="feat-check">✓</div><span>One-person-one-vote enforcement</span></div>
      <div class="feat-item"><div class="feat-check">✓</div><span>Smart validation for voting eligibility</span></div>
      <div class="feat-item"><div class="feat-check">✓</div><span>Real-time vote counting</span></div>
      <div class="feat-item"><div class="feat-check">✓</div><span>Comprehensive admin dashboard</span></div>
      <div class="feat-item"><div class="feat-check">✓</div><span>Candidates self-register and apply for elections</span></div>
    </div>
  </div>
</section>

<div class="cta-section">
  <h2>Ready to Participate?</h2>
  <p>Join thousands of voters. Register in under a minute.</p>
  <div class="cta-btns">
    <a href="${pageContext.request.contextPath}/register" class="cta-primary">Get Started</a>
    <a href="${pageContext.request.contextPath}/login"    class="cta-dark">Login Now</a>
  </div>
</div>

<footer class="site-footer"><p>© 2026 Online Voting System. All rights reserved.</p></footer>
</body>
</html>
