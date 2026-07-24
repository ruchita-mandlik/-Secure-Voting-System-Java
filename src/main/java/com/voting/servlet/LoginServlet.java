package com.voting.servlet;

import com.voting.dao.UserDAO;
import com.voting.model.User;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private final UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s != null && s.getAttribute("user") != null) { redirect(req, res); return; }
        req.getRequestDispatcher("/views/auth/login.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String email = req.getParameter("email") != null ? req.getParameter("email").trim().toLowerCase() : "";
        String pass  = req.getParameter("password") != null ? req.getParameter("password") : "";

        if (email.isEmpty() || pass.isEmpty()) {
            req.setAttribute("error", "Email and password are required.");
            req.getRequestDispatcher("/views/auth/login.jsp").forward(req, res); return;
        }

        User user = dao.findByEmail(email);

        if (user == null) {
            req.setAttribute("error", "No account found with this email.");
            req.getRequestDispatcher("/views/auth/login.jsp").forward(req, res); return;
        }

        if (!pass.equals(user.getPassword())) {
            req.setAttribute("error", "Incorrect password. Please try again.");
            req.getRequestDispatcher("/views/auth/login.jsp").forward(req, res); return;
        }

        HttpSession session = req.getSession(true);
        session.setAttribute("user", user);
        session.setMaxInactiveInterval(30 * 60);
        redirect(req, res);
    }

    private void redirect(HttpServletRequest req, HttpServletResponse res) throws IOException {
        User u = (User) req.getSession().getAttribute("user");
        String ctx = req.getContextPath();
        if      (u.isAdmin())     res.sendRedirect(ctx + "/admin/dashboard");
        else if (u.isCandidate()) res.sendRedirect(ctx + "/candidate/dashboard");
        else                      res.sendRedirect(ctx + "/voter/dashboard");
    }
}
