package com.voting.servlet;

import com.voting.dao.*;
import com.voting.model.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/candidate/dashboard")
public class CandidateDashboardServlet extends HttpServlet {
    private final CandidateDAO candidateDAO = new CandidateDAO();
    private final ElectionDAO  electionDAO  = new ElectionDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        req.setAttribute("myApplications", candidateDAO.getByUser(user.getId()));
        req.setAttribute("elections",      electionDAO.getAll());
        req.getRequestDispatcher("/views/candidate/dashboard.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        int    electionId  = Integer.parseInt(req.getParameter("electionId"));
        String party       = req.getParameter("party");
        String description = req.getParameter("description");

        if (candidateDAO.alreadyApplied(user.getId(), electionId)) {
            req.setAttribute("error", "You have already applied for this election.");
        } else {
            Candidate ca = new Candidate();
            ca.setUserId(user.getId()); ca.setElectionId(electionId);
            ca.setParty(party); ca.setDescription(description);
            if (candidateDAO.apply(ca)) req.setAttribute("success", "Application submitted! Waiting for admin approval.");
            else                        req.setAttribute("error", "Application failed. Please try again.");
        }

        req.setAttribute("myApplications", candidateDAO.getByUser(user.getId()));
        req.setAttribute("elections",      electionDAO.getAll());
        req.getRequestDispatcher("/views/candidate/dashboard.jsp").forward(req, res);
    }
}
