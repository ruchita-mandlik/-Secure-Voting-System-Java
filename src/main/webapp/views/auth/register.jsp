<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Register – VoteSecure</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
  <a href="${pageContext.request.contextPath}/" class="brand"><div class="brand-icon">🗳️</div> Online Voting System</a>
  <div class="nav-right">
    <a href="${pageContext.request.contextPath}/login" class="btn btn-outline btn-sm">Login</a>
  </div>
</nav>
<div class="auth-bg">
  <div class="auth-box">
    <div class="auth-logo"><div class="auth-logo-icon">🗳️</div></div>
    <h2>Create Account</h2>
    <p class="auth-sub">Register to participate in elections</p>
    <% if (request.getAttribute("error") != null) { %>
      <div class="alert alert-error">❌ <%= request.getAttribute("error") %></div>
    <% } %>
    <%
      String roleParam = request.getParameter("role");
      if (roleParam == null) roleParam = "voter";
    %>
    <div class="role-tabs">
      <button type="button" class="role-tab <%= "voter".equals(roleParam) ? "active" : "" %>"
        onclick="setRole('voter',this)">🗳️ Voter</button>
      <button type="button" class="role-tab <%= "candidate".equals(roleParam) ? "active" : "" %>"
        onclick="setRole('candidate',this)">👤 Candidate</button>
    </div>
    <form method="post" action="${pageContext.request.contextPath}/register" id="regForm">
      <input type="hidden" name="role" id="roleInput" value="<%= roleParam %>">
      <div class="form-group">
        <label>Full Name</label>
        <input type="text" name="name" placeholder="Your full name" required>
      </div>
      <div class="form-group">
        <label>Email Address</label>
        <input type="email" name="email" placeholder="your@email.com" required>
      </div>
      <div class="form-group">
        <label>Password</label>
        <input type="password" name="password" placeholder="Minimum 4 characters" required>
      </div>
      <div class="form-group">
        <label>Confirm Password</label>
        <input type="password" name="confirm" placeholder="Repeat your password" required>
      </div>
      <button type="submit" class="btn btn-primary btn-full" style="padding:13px;font-size:.93rem">Create Account</button>
    </form>
    <div class="auth-foot">Already have an account? <a href="${pageContext.request.contextPath}/login">Login here</a></div>
  </div>
</div>
<footer class="site-footer"><p>© 2026 Online Voting System. All rights reserved.</p></footer>
<script>
function setRole(role, btn) {
  document.getElementById('roleInput').value = role;
  document.querySelectorAll('.role-tab').forEach(b => b.classList.remove('active'));
  btn.classList.add('active');
}
</script>
</body>
</html>
