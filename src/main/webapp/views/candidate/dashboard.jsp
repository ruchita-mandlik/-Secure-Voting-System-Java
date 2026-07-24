<%@ page contentType="text/html;charset=UTF-8" import="com.voting.model.*,java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Candidate Dashboard – VoteSecure</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<% User user = (User) session.getAttribute("user"); %>
<nav class="navbar">
  <a href="${pageContext.request.contextPath}/" class="brand"><div class="brand-icon">🗳️</div> Online Voting System</a>
  <div class="nav-links">
    <a href="${pageContext.request.contextPath}/candidate/dashboard" class="active">Dashboard</a>
  </div>
  <div class="nav-right">
    <span class="nav-user">👤 <%= user.getName() %></span>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Logout</a>
  </div>
</nav>
<div class="page-hdr">
  <h1>Candidate Dashboard</h1>
  <p>Apply for elections and track your application status.</p>
</div>
<div class="inner">
  <% if (request.getAttribute("success") != null) { %>
    <div class="alert alert-success">✅ <%= request.getAttribute("success") %></div>
  <% } %>
  <% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-error">❌ <%= request.getAttribute("error") %></div>
  <% } %>

  <div class="card">
    <div class="card-header"><h2>📝 Apply for an Election</h2></div>
    <div class="card-body">
      <form method="post" action="${pageContext.request.contextPath}/candidate/dashboard">
        <div class="form-2col">
          <div class="form-group">
            <label>Select Election</label>
            <select name="electionId" required>
              <option value="">-- Select Election --</option>
              <%
                List<Election> elections = (List<Election>) request.getAttribute("elections");
                if (elections != null) for (Election e : elections) {
                  if (!e.isCompleted()) {
              %>
                <option value="<%= e.getId() %>"><%= e.getTitle() %> (<%= e.getStatus() %>)</option>
              <% } } %>
            </select>
          </div>
          <div class="form-group">
            <label>Party / Group Name</label>
            <input type="text" name="party" placeholder="e.g. Independent">
          </div>
          <div class="form-group form-full">
            <label>About You (optional)</label>
            <textarea name="description" placeholder="Brief description about yourself and your goals..."></textarea>
          </div>
          <div>
            <button type="submit" class="btn btn-primary" style="padding:11px 26px">Submit Application</button>
          </div>
        </div>
      </form>
    </div>
  </div>

  <div class="card">
    <div class="card-header"><h2>📋 My Applications</h2></div>
    <div class="card-body" style="padding:0">
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>Election</th><th>Party</th><th>Status</th><th>Applied On</th><th>Votes</th></tr>
          </thead>
          <tbody>
            <%
              List<Candidate> apps = (List<Candidate>) request.getAttribute("myApplications");
              if (apps != null && !apps.isEmpty()) {
                for (Candidate ca : apps) {
            %>
            <tr>
              <td><strong><%= ca.getElectionTitle() %></strong></td>
              <td><%= ca.getParty() != null ? ca.getParty() : "—" %></td>
              <td>
                <% if ("approved".equals(ca.getStatus())) { %><span class="badge badge-approved">approved</span>
                <% } else if ("rejected".equals(ca.getStatus())) { %><span class="badge badge-rejected">rejected</span>
                <% } else { %><span class="badge badge-pending">pending</span><% } %>
              </td>
              <td class="td-small"><%= ca.getCreatedAt() != null ? ca.getCreatedAt().toLocalDate() : "—" %></td>
              <td><strong style="color:var(--blue)"><%= ca.getVoteCount() %></strong></td>
            </tr>
            <% } } else { %>
            <tr><td colspan="5" style="text-align:center;color:var(--muted);padding:30px">No applications yet. Apply above!</td></tr>
            <% } %>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>
<footer class="site-footer"><p>© 2026 Online Voting System. All rights reserved.</p></footer>
</body>
</html>
