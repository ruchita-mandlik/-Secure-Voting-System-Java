package com.voting.servlet;

import com.voting.dao.*;
import com.voting.model.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/voter/dashboard")
public class VoterDashboardServlet extends HttpServlet {
    private final ElectionDAO  electionDAO  = new ElectionDAO();
    private final VoteDAO      voteDAO      = new VoteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        List<Election> elections = electionDAO.getAll();
        for (Election e : elections)
            req.setAttribute("voted_" + e.getId(), voteDAO.hasVoted(user.getId(), e.getId()));
        req.setAttribute("elections", elections);
        req.getRequestDispatcher("/views/voter/dashboard.jsp").forward(req, res);
    }
}
