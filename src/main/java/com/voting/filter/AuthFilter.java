package com.voting.filter;

import com.voting.model.User;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest  request  = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        String path = request.getServletPath();

        // Public paths — no login needed
        boolean isPublic = path.equals("") || path.equals("/") || path.equals("/index.jsp")
                || path.equals("/login") || path.equals("/register")
                || path.equals("/logout")
                || path.startsWith("/css/") || path.startsWith("/js/") || path.startsWith("/images/");

        if (isPublic) { chain.doFilter(req, res); return; }

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Role protection
        if (path.startsWith("/admin/") && !user.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/voter/dashboard");
            return;
        }
        if (path.startsWith("/candidate/") && !user.isCandidate() && !user.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/voter/dashboard");
            return;
        }

        chain.doFilter(req, res);
    }

    @Override public void init(FilterConfig fc) {}
    @Override public void destroy() {}
}
