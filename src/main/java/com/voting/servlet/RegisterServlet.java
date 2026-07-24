package com.voting.servlet;

import com.voting.dao.UserDAO;
import com.voting.model.User;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private final UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("/views/auth/register.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String name    = trim(req.getParameter("name"));
        String email   = trim(req.getParameter("email")).toLowerCase();
        String pass    = req.getParameter("password") != null ? req.getParameter("password") : "";
        String confirm = req.getParameter("confirm")  != null ? req.getParameter("confirm")  : "";
        String role    = req.getParameter("role");
        // only allow voter or candidate at registration
        if (!"candidate".equals(role)) role = "voter";

        // Validate
        if (name.isEmpty())           { error(req, res, "Full name is required.");           return; }
        if (!email.contains("@"))     { error(req, res, "Enter a valid email address.");     return; }
        if (pass.length() < 4)        { error(req, res, "Password must be at least 4 characters."); return; }
        if (!pass.equals(confirm))    { error(req, res, "Passwords do not match.");          return; }
        if (dao.emailExists(email))   { error(req, res, "Email already registered. Please login."); return; }

        User user = new User(name, email, pass, role);
        if (dao.register(user)) {
            res.sendRedirect(req.getContextPath() + "/login?registered=1");
        } else {
            error(req, res, "Registration failed: " + dao.getLastError());
        }
    }

    private void error(HttpServletRequest req, HttpServletResponse res, String msg)
            throws ServletException, IOException {
        req.setAttribute("error", msg);
        req.getRequestDispatcher("/views/auth/register.jsp").forward(req, res);
    }

    private String trim(String s) { return s != null ? s.trim() : ""; }
}
