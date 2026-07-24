<%@ page contentType="text/html;charset=UTF-8" import="com.voting.model.*,java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Manage Elections – VoteSecure</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
  <a href="${pageContext.request.contextPath}/" class="brand"><div class="brand-icon">🗳️</div> Online Voting System</a>
  <div class="nav-links">
    <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
    <a href="${pageContext.request.contextPath}/admin/elections" class="active">Elections</a>
    <a href="${pageContext.request.contextPath}/admin/candidates">Candidates</a>
    <a href="${pageContext.request.contextPath}/admin/users">Users</a>
    <a href="${pageContext.request.contextPath}/admin/results">Results</a>
  </div>
  <div class="nav-right">
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Logout</a>
  </div>
</nav>
<div class="page-hdr"><h1>🗳️ Manage Elections</h1><p>Create and manage all elections.</p></div>
<div class="inner">
  <div class="card">
    <div class="card-header"><h2>➕ Create New Election</h2></div>
    <div class="card-body">
      <form method="post" action="${pageContext.request.contextPath}/admin/elections">
        <input type="hidden" name="action" value="create">
        <div class="form-2col">
          <div class="form-group form-full">
            <label>Election Title</label>
            <input type="text" name="title" placeholder="e.g. Student Council Election 2026" required>
          </div>
          <div class="form-group form-full">
            <label>Description</label>
            <textarea name="description" placeholder="Brief description of this election..."></textarea>
          </div>
          <div class="form-group">
            <label>Start Date &amp; Time</label>
            <input type="datetime-local" name="start_date" required>
          </div>
          <div class="form-group">
            <label>End Date &amp; Time</label>
            <input type="datetime-local" name="end_date" required>
          </div>
          <div class="form-group">
            <label>Initial Status</label>
            <select name="status">
              <option value="Upcoming">Upcoming</option>
              <option value="Active">Active</option>
            </select>
          </div>
          <div style="display:flex;align-items:flex-end">
            <button type="submit" class="btn btn-primary" style="padding:11px 24px">Create Election</button>
          </div>
        </div>
      </form>
    </div>
  </div>

  <div class="card">
    <div class="card-header"><h2>All Elections</h2></div>
    <div class="card-body" style="padding:0">
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>Title</th><th>Status</th><th>Start</th><th>End</th><th>Actions</th></tr>
          </thead>
          <tbody>
            <%
              List<Election> elections = (List<Election>) request.getAttribute("elections");
              if (elections != null && !elections.isEmpty()) {
                for (Election e : elections) {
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
                <div class="action-row">
                  <form method="post" action="${pageContext.request.contextPath}/admin/elections" style="display:inline">
                    <input type="hidden" name="action" value="status">
                    <input type="hidden" name="id" value="<%= e.getId() %>">
                    <select name="status" onchange="this.form.submit()" class="btn btn-sm btn-outline" style="padding:5px 8px">
                      <option <%= "Active".equals(e.getStatus())    ? "selected" : "" %> value="Active">Active</option>
                      <option <%= "Upcoming".equals(e.getStatus())  ? "selected" : "" %> value="Upcoming">Upcoming</option>
                      <option <%= "Completed".equals(e.getStatus()) ? "selected" : "" %> value="Completed">Completed</option>
                    </select>
                  </form>
                  <form method="post" action="${pageContext.request.contextPath}/admin/elections" style="display:inline"
                    onsubmit="return confirm('Delete this election?')">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="id" value="<%= e.getId() %>">
                    <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                  </form>
                </div>
              </td>
            </tr>
            <% } } else { %>
            <tr><td colspan="5" style="text-align:center;color:var(--muted);padding:30px">No elections yet. Create one above!</td></tr>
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
