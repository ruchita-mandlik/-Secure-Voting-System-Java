<%@ page contentType="text/html;charset=UTF-8" import="com.voting.model.*,java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Manage Candidates – VoteSecure</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
  <a href="${pageContext.request.contextPath}/" class="brand"><div class="brand-icon">🗳️</div> Online Voting System</a>
  <div class="nav-links">
    <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
    <a href="${pageContext.request.contextPath}/admin/elections">Elections</a>
    <a href="${pageContext.request.contextPath}/admin/candidates" class="active">Candidates</a>
    <a href="${pageContext.request.contextPath}/admin/users">Users</a>
    <a href="${pageContext.request.contextPath}/admin/results">Results</a>
  </div>
  <div class="nav-right">
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Logout</a>
  </div>
</nav>
<div class="page-hdr"><h1>👤 Manage Candidates</h1><p>Approve or reject candidate applications.</p></div>
<div class="inner">
  <%
    List<Candidate> pending    = (List<Candidate>) request.getAttribute("pending");
    List<Candidate> candidates = (List<Candidate>) request.getAttribute("candidates");
  %>

  <% if (pending != null && !pending.isEmpty()) { %>
  <div class="card">
    <div class="card-header">
      <h2>⏳ Pending Approvals (<%= pending.size() %>)</h2>
      <span class="badge badge-pending">Needs Action</span>
    </div>
    <div class="card-body" style="padding:0">
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>Name</th><th>Election</th><th>Party</th><th>About</th><th>Actions</th></tr>
          </thead>
          <tbody>
            <% for (Candidate ca : pending) { %>
            <tr>
              <td><strong><%= ca.getUserName() %></strong></td>
              <td><%= ca.getElectionTitle() %></td>
              <td><%= ca.getParty() != null ? ca.getParty() : "—" %></td>
              <td style="max-width:200px;font-size:.82rem"><%= ca.getDescription() != null ? ca.getDescription() : "—" %></td>
              <td>
                <div class="action-row">
                  <form method="post" action="${pageContext.request.contextPath}/admin/candidates" style="display:inline">
                    <input type="hidden" name="action" value="approve">
                    <input type="hidden" name="id" value="<%= ca.getId() %>">
                    <button type="submit" class="btn btn-success btn-sm">✓ Approve</button>
                  </form>
                  <form method="post" action="${pageContext.request.contextPath}/admin/candidates" style="display:inline">
                    <input type="hidden" name="action" value="reject">
                    <input type="hidden" name="id" value="<%= ca.getId() %>">
                    <button type="submit" class="btn btn-danger btn-sm">✗ Reject</button>
                  </form>
                </div>
              </td>
            </tr>
            <% } %>
          </tbody>
        </table>
      </div>
    </div>
  </div>
  <% } %>

  <div class="card">
    <div class="card-header"><h2>All Candidates</h2></div>
    <div class="card-body" style="padding:0">
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>Name</th><th>Election</th><th>Party</th><th>Status</th><th>Votes</th><th>Action</th></tr>
          </thead>
          <tbody>
            <% if (candidates != null && !candidates.isEmpty()) {
                 for (Candidate ca : candidates) { %>
            <tr>
              <td><strong><%= ca.getUserName() %></strong></td>
              <td><%= ca.getElectionTitle() %></td>
              <td><%= ca.getParty() != null ? ca.getParty() : "—" %></td>
              <td>
                <% if ("approved".equals(ca.getStatus())) { %><span class="badge badge-approved">approved</span>
                <% } else if ("rejected".equals(ca.getStatus())) { %><span class="badge badge-rejected">rejected</span>
                <% } else { %><span class="badge badge-pending">pending</span><% } %>
              </td>
              <td><strong style="color:var(--blue)"><%= ca.getVoteCount() %></strong></td>
              <td>
                <form method="post" action="${pageContext.request.contextPath}/admin/candidates" style="display:inline"
                  onsubmit="return confirm('Delete this candidate?')">
                  <input type="hidden" name="action" value="delete">
                  <input type="hidden" name="id" value="<%= ca.getId() %>">
                  <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                </form>
              </td>
            </tr>
            <% } } else { %>
            <tr><td colspan="6" style="text-align:center;color:var(--muted);padding:30px">No candidates yet.</td></tr>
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
