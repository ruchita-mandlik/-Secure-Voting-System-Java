package com.voting.servlet;

import com.voting.dao.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private final ElectionDAO  eDAO = new ElectionDAO();
    private final CandidateDAO cDAO = new CandidateDAO();
    private final UserDAO      uDAO = new UserDAO();
    private final VoteDAO      vDAO = new VoteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("totalElections",  eDAO.getAll().size());
        req.setAttribute("activeElections", eDAO.getActive().size());
        req.setAttribute("totalCandidates", cDAO.getAll().size());
        req.setAttribute("pendingCandidates", cDAO.getPending().size());
        req.setAttribute("totalUsers",      uDAO.getAll().size());
        req.getRequestDispatcher("/views/admin/dashboard.jsp").forward(req, res);
    }
}
