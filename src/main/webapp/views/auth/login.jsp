<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Login – VoteSecure</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
  <a href="${pageContext.request.contextPath}/" class="brand"><div class="brand-icon">🗳️</div> Online Voting System</a>
  <div class="nav-right">
    <a href="${pageContext.request.contextPath}/register" class="btn btn-primary btn-sm">Register</a>
  </div>
</nav>
<div class="auth-bg">
  <div class="auth-box">
    <div class="auth-logo"><div class="auth-logo-icon">🗳️</div></div>
    <h2>Welcome Back</h2>
    <p class="auth-sub">Login to your account</p>
    <% if ("1".equals(request.getParameter("registered"))) { %>
      <div class="alert alert-success">✅ Registered successfully! Please login.</div>
    <% } %>
    <% if (request.getAttribute("error") != null) { %>
      <div class="alert alert-error">❌ <%= request.getAttribute("error") %></div>
    <% } %>
    <form method="post" action="${pageContext.request.contextPath}/login">
      <div class="form-group">
        <label>Email Address</label>
        <input type="email" name="email" placeholder="your@email.com" required>
      </div>
      <div class="form-group">
        <label>Password</label>
        <input type="password" name="password" placeholder="Your password" required>
      </div>
      <button type="submit" class="btn btn-primary btn-full" style="padding:13px;font-size:.93rem">Login</button>
    </form>
    <div class="auth-foot">Don't have an account? <a href="${pageContext.request.contextPath}/register">Register here</a></div>
  </div>
</div>
<footer class="site-footer"><p>© 2026 Online Voting System. All rights reserved.</p></footer>
</body>
</html>
