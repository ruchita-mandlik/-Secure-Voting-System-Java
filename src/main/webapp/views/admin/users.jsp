<%@ page contentType="text/html;charset=UTF-8" import="com.voting.model.*,java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Manage Users – VoteSecure</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<% User currentUser = (User) session.getAttribute("user"); %>
<nav class="navbar">
  <a href="${pageContext.request.contextPath}/" class="brand"><div class="brand-icon">🗳️</div> Online Voting System</a>
  <div class="nav-links">
    <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
    <a href="${pageContext.request.contextPath}/admin/elections">Elections</a>
    <a href="${pageContext.request.contextPath}/admin/candidates">Candidates</a>
    <a href="${pageContext.request.contextPath}/admin/users" class="active">Users</a>
    <a href="${pageContext.request.contextPath}/admin/results">Results</a>
  </div>
  <div class="nav-right">
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Logout</a>
  </div>
</nav>
<div class="page-hdr"><h1>👥 Manage Users</h1><p>View all registered users. Promote to admin or remove accounts.</p></div>
<div class="inner">
  <div class="alert alert-info">💡 To promote a voter to admin, click <strong>Make Admin</strong>. You can also demote admins back to voter.</div>
  <div class="card">
    <div class="card-header"><h2>All Users</h2></div>
    <div class="card-body" style="padding:0">
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>Name</th><th>Email</th><th>Role</th><th>Joined</th><th>Actions</th></tr>
          </thead>
          <tbody>
            <%
              List<User> users = (List<User>) request.getAttribute("users");
              if (users != null && !users.isEmpty()) {
                for (User u : users) {
                  boolean isMe = u.getId() == currentUser.getId();
            %>
            <tr>
              <td><strong><%= u.getName() %></strong></td>
              <td><%= u.getEmail() %></td>
              <td>
                <% if ("admin".equals(u.getRole())) { %><span class="badge badge-admin">admin</span>
                <% } else if ("candidate".equals(u.getRole())) { %><span class="badge badge-candidate">candidate</span>
                <% } else { %><span class="badge badge-voter">voter</span><% } %>
              </td>
              <td class="td-small"><%= u.getCreatedAt() != null ? u.getCreatedAt().toLocalDate() : "—" %></td>
              <td>
                <% if (isMe) { %>
                  <span class="td-small">(You)</span>
                <% } else { %>
                  <div class="action-row">
                    <% if (!"admin".equals(u.getRole())) { %>
                    <form method="post" action="${pageContext.request.contextPath}/admin/users" style="display:inline">
                      <input type="hidden" name="action" value="promote">
                      <input type="hidden" name="userId" value="<%= u.getId() %>">
                      <button type="submit" class="btn btn-success btn-sm">Make Admin</button>
                    </form>
                    <% } else { %>
                    <form method="post" action="${pageContext.request.contextPath}/admin/users" style="display:inline">
                      <input type="hidden" name="action" value="demote">
                      <input type="hidden" name="userId" value="<%= u.getId() %>">
                      <button type="submit" class="btn btn-gray btn-sm">Demote</button>
                    </form>
                    <% } %>
                    <form method="post" action="${pageContext.request.contextPath}/admin/users" style="display:inline"
                      onsubmit="return confirm('Delete user <%= u.getName() %>?')">
                      <input type="hidden" name="action" value="delete">
                      <input type="hidden" name="userId" value="<%= u.getId() %>">
                      <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                    </form>
                  </div>
                <% } %>
              </td>
            </tr>
            <% } } else { %>
            <tr><td colspan="5" style="text-align:center;color:var(--muted);padding:30px">No users yet.</td></tr>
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
