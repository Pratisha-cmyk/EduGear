package com.edugear.controller;

import com.edugear.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    private static final String[] PUBLIC_PAGES = {
        "/login.jsp", "/register.jsp", "/LoginServlet", "/RegisterServlet",
        "/index.jsp", "/forgot-password.jsp", "/ResetPasswordServlet", "/error-404.jsp"
    };

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String path = req.getRequestURI().substring(req.getContextPath().length());

        for (String page : PUBLIC_PAGES) {
            if (path.equals(page)) {
                chain.doFilter(request, response);
                return;
            }
        }

        if (path.startsWith("/css/") || path.startsWith("/js/") || path.startsWith("/images/")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedUser") : null;

        if (user == null) {
            // check if it's an unknown page - let tomcat handle 404
            String realPath = req.getServletContext().getRealPath(path);
            if (realPath == null || !new java.io.File(realPath).exists()) {
                chain.doFilter(request, response);
                return;
            }
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        chain.doFilter(request, response);
    }

    @Override public void init(FilterConfig filterConfig) {}
    @Override public void destroy() {}
}