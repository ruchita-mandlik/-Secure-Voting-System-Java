package com.voting.servlet;

import com.voting.dao.CandidateDAO;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/candidates")
public class AdminCandidateServlet extends HttpServlet {
    private final CandidateDAO dao = new CandidateDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("candidates", dao.getAll());
        req.setAttribute("pending",    dao.getPending());
        req.getRequestDispatcher("/views/admin/candidates.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        int id = Integer.parseInt(req.getParameter("id"));
        if      ("approve".equals(action)) dao.updateStatus(id, "approved");
        else if ("reject".equals(action))  dao.updateStatus(id, "rejected");
        else if ("delete".equals(action))  dao.delete(id);
        res.sendRedirect(req.getContextPath() + "/admin/candidates");
    }
}
