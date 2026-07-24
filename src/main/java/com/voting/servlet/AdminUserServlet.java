package com.voting.servlet;

import com.voting.dao.UserDAO;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/users")
public class AdminUserServlet extends HttpServlet {
    private final UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("users", dao.getAll());
        req.getRequestDispatcher("/views/admin/users.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        int userId = Integer.parseInt(req.getParameter("userId"));
        if      ("promote".equals(action)) dao.updateRole(userId, "admin");
        else if ("demote".equals(action))  dao.updateRole(userId, "voter");
        else if ("delete".equals(action))  dao.delete(userId);
        res.sendRedirect(req.getContextPath() + "/admin/users");
    }
}
