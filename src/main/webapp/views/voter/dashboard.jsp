<%@ page contentType="text/html;charset=UTF-8" import="com.voting.model.*,java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Voter Dashboard – VoteSecure</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<% User user = (User) session.getAttribute("user"); %>
<nav class="navbar">
  <a href="${pageContext.request.contextPath}/" class="brand"><div class="brand-icon">🗳️</div> Online Voting System</a>
  <div class="nav-links">
    <a href="${pageContext.request.contextPath}/voter/dashboard" class="active">Dashboard</a>
  </div>
  <div class="nav-right">
    <span class="nav-user">👤 <%= user.getName() %></span>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Logout</a>
  </div>
</nav>
<div class="page-hdr">
  <h1>Voter Dashboard</h1>
  <p>Welcome, <%= user.getName() %>! Cast your vote in active elections below.</p>
</div>
<div class="inner">
  <% if ("voted".equals(request.getParameter("success"))) { %>
    <div class="alert alert-success">✅ Your vote has been cast successfully!</div>
  <% } %>
  <% if ("already_voted".equals(request.getParameter("error"))) { %>
    <div class="alert alert-warning">⚠️ You have already voted in this election.</div>
  <% } %>
  <% if ("failed".equals(request.getParameter("error"))) { %>
    <div class="alert alert-error">❌ Failed to cast vote. Please try again.</div>
  <% } %>

  <div class="card">
    <div class="card-header"><h2>📋 Elections</h2></div>
    <div class="card-body" style="padding:0">
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>Election</th><th>Status</th><th>Start Date</th><th>End Date</th><th>Action</th></tr>
          </thead>
          <tbody>
            <%
              List<Election> elections = (List<Election>) request.getAttribute("elections");
              if (elections != null && !elections.isEmpty()) {
                for (Election e : elections) {
                  Boolean voted = (Boolean) request.getAttribute("voted_" + e.getId());
                  if (voted == null) voted = false;
            %>
            <tr>
              <td>
                <strong><%= e.getTitle() %></strong>
                <% if (e.getDescription() != null && !e.getDescription().isEmpty()) { %>
                  <br><small class="td-small"><%= e.getDescription() %></small>
                <% } %>
              </td>
              <td>
                <% if ("Active".equals(e.getStatus())) { %><span class="badge badge-active">Active</span>
                <% } else if ("Upcoming".equals(e.getStatus())) { %><span class="badge badge-upcoming">Upcoming</span>
                <% } else { %><span class="badge badge-completed">Completed</span><% } %>
              </td>
              <td class="td-small"><%= e.getStartDate() != null ? e.getStartDate().toString().replace("T"," ") : "-" %></td>
              <td class="td-small"><%= e.getEndDate()   != null ? e.getEndDate().toString().replace("T"," ")   : "-" %></td>
              <td>
                <% if (e.isActive() && !voted) { %>
                  <a href="${pageContext.request.contextPath}/voter/vote?electionId=<%= e.getId() %>" class="btn btn-primary btn-sm">Vote Now</a>
                <% } else if (voted) { %>
                  <span class="badge badge-voted">✓ Voted</span>
                <% } else if (e.isUpcoming()) { %>
                  <span class="td-small">Not started yet</span>
                <% } else { %>
                  <span class="td-small">Closed</span>
                <% } %>
              </td>
            </tr>
            <% } } else { %>
            <tr><td colspan="5" style="text-align:center;color:var(--muted);padding:30px">No elections available yet.</td></tr>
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
