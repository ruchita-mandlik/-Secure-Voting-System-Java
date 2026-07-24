<%@ page contentType="text/html;charset=UTF-8" import="com.voting.model.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Admin Dashboard – VoteSecure</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<% User user = (User) session.getAttribute("user"); %>
<nav class="navbar">
  <a href="${pageContext.request.contextPath}/" class="brand"><div class="brand-icon">🗳️</div> Online Voting System</a>
  <div class="nav-links">
    <a href="${pageContext.request.contextPath}/admin/dashboard" class="active">Dashboard</a>
    <a href="${pageContext.request.contextPath}/admin/elections">Elections</a>
    <a href="${pageContext.request.contextPath}/admin/candidates">Candidates</a>
    <a href="${pageContext.request.contextPath}/admin/users">Users</a>
    <a href="${pageContext.request.contextPath}/admin/results">Results</a>
  </div>
  <div class="nav-right">
    <span class="nav-user">🛡️ <%= user.getName() %></span>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Logout</a>
  </div>
</nav>
<div class="page-hdr">
  <h1>Admin Dashboard</h1>
  <p>Manage elections, candidates, users and view results.</p>
</div>
<div class="inner">
  <div class="stats-grid">
    <div class="stat-card"><div class="stat-icon">🗳️</div><div class="stat-number"><%= request.getAttribute("totalElections") %></div><div class="stat-label">Total Elections</div></div>
    <div class="stat-card"><div class="stat-icon">✅</div><div class="stat-number"><%= request.getAttribute("activeElections") %></div><div class="stat-label">Active Elections</div></div>
    <div class="stat-card"><div class="stat-icon">👤</div><div class="stat-number"><%= request.getAttribute("totalCandidates") %></div><div class="stat-label">Total Candidates</div></div>
    <div class="stat-card"><div class="stat-icon">⏳</div><div class="stat-number"><%= request.getAttribute("pendingCandidates") %></div><div class="stat-label">Pending Approval</div></div>
    <div class="stat-card"><div class="stat-icon">👥</div><div class="stat-number"><%= request.getAttribute("totalUsers") %></div><div class="stat-label">Registered Users</div></div>
  </div>
  <div class="admin-tiles">
    <a href="${pageContext.request.contextPath}/admin/elections" class="admin-tile t1"><div class="tile-icon">🗳️</div><h3>Elections</h3><p>Create and manage elections. Set status to Active when ready.</p></a>
    <a href="${pageContext.request.contextPath}/admin/candidates" class="admin-tile t2"><div class="tile-icon">👤</div><h3>Candidates</h3><p>Approve or reject candidate applications from users.</p></a>
    <a href="${pageContext.request.contextPath}/admin/users" class="admin-tile t3"><div class="tile-icon">👥</div><h3>Users</h3><p>View all users, promote to admin or remove accounts.</p></a>
    <a href="${pageContext.request.contextPath}/admin/results" class="admin-tile t4"><div class="tile-icon">📊</div><h3>Results</h3><p>View live vote counts and results for each election.</p></a>
  </div>
</div>
<footer class="site-footer"><p>© 2026 Online Voting System. All rights reserved.</p></footer>
</body>
</html>
