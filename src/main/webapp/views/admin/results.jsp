<%@ page contentType="text/html;charset=UTF-8" import="com.voting.model.*,java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Election Results – VoteSecure</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
  <a href="${pageContext.request.contextPath}/" class="brand"><div class="brand-icon">🗳️</div> Online Voting System</a>
  <div class="nav-links">
    <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
    <a href="${pageContext.request.contextPath}/admin/elections">Elections</a>
    <a href="${pageContext.request.contextPath}/admin/candidates">Candidates</a>
    <a href="${pageContext.request.contextPath}/admin/users">Users</a>
    <a href="${pageContext.request.contextPath}/admin/results" class="active">Results</a>
  </div>
  <div class="nav-right">
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Logout</a>
  </div>
</nav>
<div class="page-hdr"><h1>📊 Election Results</h1><p>Live vote counts for each election.</p></div>
<div class="inner">
  <div class="card" style="margin-bottom:20px">
    <div class="card-body">
      <form method="get" action="${pageContext.request.contextPath}/admin/results">
        <div style="display:flex;gap:12px;align-items:flex-end">
          <div class="form-group" style="flex:1;margin:0">
            <label>Select Election</label>
            <select name="electionId">
              <option value="">-- Select Election --</option>
              <%
                List<Election> elections = (List<Election>) request.getAttribute("elections");
                String selId = request.getParameter("electionId");
                if (elections != null) for (Election e : elections) {
              %>
                <option value="<%= e.getId() %>"
                  <%= (selId != null && selId.equals(String.valueOf(e.getId()))) ? "selected" : "" %>>
                  <%= e.getTitle() %> (<%= e.getStatus() %>)
                </option>
              <% } %>
            </select>
          </div>
          <button type="submit" class="btn btn-primary" style="padding:11px 24px">View Results</button>
        </div>
      </form>
    </div>
  </div>

  <%
    Election election = (Election) request.getAttribute("election");
    List<Candidate> candidates = (List<Candidate>) request.getAttribute("candidates");
    Integer totalVotes = (Integer) request.getAttribute("totalVotes");
    if (election != null) {
  %>
  <div class="card">
    <div class="card-header">
      <h2>📊 <%= election.getTitle() %></h2>
      <% if ("Active".equals(election.getStatus())) { %><span class="badge badge-active">Active</span>
      <% } else if ("Upcoming".equals(election.getStatus())) { %><span class="badge badge-upcoming">Upcoming</span>
      <% } else { %><span class="badge badge-completed">Completed</span><% } %>
    </div>
    <div class="card-body">
      <p style="color:var(--muted);margin-bottom:28px">
        Total votes cast: <strong style="color:var(--dark);font-size:1.15rem"><%= totalVotes != null ? totalVotes : 0 %></strong>
      </p>
      <%
        int tv = (totalVotes != null) ? totalVotes : 0;
        // find leader
        int maxVotes = 0;
        if (candidates != null) for (Candidate ca : candidates) if (ca.getVoteCount() > maxVotes) maxVotes = ca.getVoteCount();
        if (candidates != null && !candidates.isEmpty()) {
          for (Candidate ca : candidates) {
            double pct = tv > 0 ? (ca.getVoteCount() * 100.0 / tv) : 0;
            boolean isLeader = tv > 0 && ca.getVoteCount() == maxVotes;
      %>
      <div class="result-row">
        <div class="result-head">
          <div>
            <span class="result-name"><%= ca.getUserName() %></span>
            <span class="result-party"><%= ca.getParty() != null ? ca.getParty() : "" %></span>
            <% if (isLeader) { %> <span class="badge badge-approved">🏆 Leading</span><% } %>
          </div>
          <div>
            <span class="result-votes"><%= ca.getVoteCount() %> votes</span>
            <span class="result-pct"><%= String.format("%.1f", pct) %>%</span>
          </div>
        </div>
        <div class="bar-bg">
          <div class="bar-fill" style="width:<%= String.format("%.1f", pct) %>%"></div>
        </div>
      </div>
      <% } } else { %>
        <div class="alert alert-warning">⚠️ No approved candidates for this election.</div>
      <% } %>
    </div>
  </div>
  <% } %>
</div>
<footer class="site-footer"><p>© 2026 Online Voting System. All rights reserved.</p></footer>
</body>
</html>
