package com.voting.servlet;

import com.voting.dao.*;
import com.voting.model.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/results")
public class AdminResultsServlet extends HttpServlet {
    private final ElectionDAO  eDAO = new ElectionDAO();
    private final CandidateDAO cDAO = new CandidateDAO();
    private final VoteDAO      vDAO = new VoteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        List<Election> elections = eDAO.getAll();
        req.setAttribute("elections", elections);
        String idParam = req.getParameter("electionId");
        if (idParam != null && !idParam.isEmpty()) {
            int id = Integer.parseInt(idParam);
            Election election = eDAO.findById(id);
            req.setAttribute("election",   election);
            req.setAttribute("candidates", cDAO.getByElection(id));
            req.setAttribute("totalVotes", vDAO.totalVotes(id));
        }
        req.getRequestDispatcher("/views/admin/results.jsp").forward(req, res);
    }
}
