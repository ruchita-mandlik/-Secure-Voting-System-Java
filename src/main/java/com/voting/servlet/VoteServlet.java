package com.voting.servlet;

import com.voting.dao.*;
import com.voting.model.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/voter/vote")
public class VoteServlet extends HttpServlet {
    private final ElectionDAO  electionDAO  = new ElectionDAO();
    private final CandidateDAO candidateDAO = new CandidateDAO();
    private final VoteDAO      voteDAO      = new VoteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        int electionId = Integer.parseInt(req.getParameter("electionId"));
        Election election = electionDAO.findById(electionId);

        if (election == null || !election.isActive()) {
            res.sendRedirect(req.getContextPath() + "/voter/dashboard"); return;
        }
        if (voteDAO.hasVoted(user.getId(), electionId)) {
            res.sendRedirect(req.getContextPath() + "/voter/dashboard?error=already_voted"); return;
        }

        req.setAttribute("election",   election);
        req.setAttribute("candidates", candidateDAO.getByElection(electionId));
        req.getRequestDispatcher("/views/voter/vote.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        int electionId  = Integer.parseInt(req.getParameter("electionId"));
        int candidateId = Integer.parseInt(req.getParameter("candidateId"));

        if (voteDAO.hasVoted(user.getId(), electionId)) {
            res.sendRedirect(req.getContextPath() + "/voter/dashboard?error=already_voted"); return;
        }
        boolean ok = voteDAO.cast(user.getId(), electionId, candidateId);
        res.sendRedirect(req.getContextPath() + "/voter/dashboard?" + (ok ? "success=voted" : "error=failed"));
    }
}
