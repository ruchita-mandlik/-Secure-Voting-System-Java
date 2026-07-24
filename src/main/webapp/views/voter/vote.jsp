<%@ page contentType="text/html;charset=UTF-8" import="com.voting.model.*,java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Vote – VoteSecure</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<% User user = (User) session.getAttribute("user");
   Election election = (Election) request.getAttribute("election"); %>
<nav class="navbar">
  <a href="${pageContext.request.contextPath}/" class="brand"><div class="brand-icon">🗳️</div> Online Voting System</a>
  <div class="nav-right">
    <a href="${pageContext.request.contextPath}/voter/dashboard" class="btn btn-outline btn-sm">← Back</a>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Logout</a>
  </div>
</nav>
<div class="page-hdr">
  <h1>🗳️ <%= election.getTitle() %></h1>
  <p>Select one candidate and confirm your vote. This cannot be undone.</p>
</div>
<div class="inner" style="max-width:960px">
  <%
    List<Candidate> candidates = (List<Candidate>) request.getAttribute("candidates");
    if (candidates != null && !candidates.isEmpty()) {
  %>
  <form method="post" action="${pageContext.request.contextPath}/voter/vote" id="voteForm">
    <input type="hidden" name="electionId" value="<%= election.getId() %>">
    <div class="vote-grid">
      <% for (int i = 0; i < candidates.size(); i++) {
           Candidate ca = candidates.get(i); %>
      <label class="vote-card <%= i == 0 ? "selected" : "" %>" onclick="selectCard(this)">
        <input type="radio" name="candidateId" value="<%= ca.getId() %>" <%= i == 0 ? "checked" : "" %> required>
        <div class="vote-avatar">👤</div>
        <div class="vote-name"><%= ca.getUserName() %></div>
        <div class="vote-party"><%= ca.getParty() != null ? ca.getParty() : "Independent" %></div>
        <% if (ca.getDescription() != null && !ca.getDescription().isEmpty()) { %>
          <p class="vote-desc"><%= ca.getDescription() %></p>
        <% } %>
      </label>
      <% } %>
    </div>
    <div style="text-align:center;margin-top:26px">
      <button type="submit" class="btn btn-primary" style="padding:14px 44px;font-size:.97rem">🗳️ Confirm Vote</button>
    </div>
  </form>
  <% } else { %>
    <div class="alert alert-warning">⚠️ No approved candidates for this election yet.</div>
    <div style="text-align:center;margin-top:20px">
      <a href="${pageContext.request.contextPath}/voter/dashboard" class="btn btn-primary">← Back to Dashboard</a>
    </div>
  <% } %>
</div>
<footer class="site-footer"><p>© 2026 Online Voting System. All rights reserved.</p></footer>
<script>
function selectCard(el) {
  document.querySelectorAll('.vote-card').forEach(c => c.classList.remove('selected'));
  el.classList.add('selected');
  el.querySelector('input[type=radio]').checked = true;
}
</script>
</body>
</html>
