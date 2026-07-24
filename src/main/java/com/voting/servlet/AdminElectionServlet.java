package com.voting.servlet;

import com.voting.dao.ElectionDAO;
import com.voting.model.Election;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@WebServlet("/admin/elections")
public class AdminElectionServlet extends HttpServlet {
    private final ElectionDAO dao = new ElectionDAO();
    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("elections", dao.getAll());
        req.getRequestDispatcher("/views/admin/elections.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("create".equals(action)) {
            Election e = new Election();
            e.setTitle(req.getParameter("title"));
            e.setDescription(req.getParameter("description"));
            e.setStartDate(LocalDateTime.parse(req.getParameter("start_date"), FMT));
            e.setEndDate(LocalDateTime.parse(req.getParameter("end_date"), FMT));
            e.setStatus(req.getParameter("status") != null ? req.getParameter("status") : "Upcoming");
            dao.create(e);
        } else if ("status".equals(action)) {
            dao.updateStatus(Integer.parseInt(req.getParameter("id")), req.getParameter("status"));
        } else if ("delete".equals(action)) {
            dao.delete(Integer.parseInt(req.getParameter("id")));
        }
        res.sendRedirect(req.getContextPath() + "/admin/elections");
    }
}
