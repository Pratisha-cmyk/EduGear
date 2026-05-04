package com.edugear.controller;

import com.edugear.dao.UserDAO;
import com.edugear.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/UserServlet")
public class UserServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User loggedUser = (User) session.getAttribute("loggedUser");

        if (loggedUser == null || !"admin".equals(loggedUser.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        UserDAO dao = new UserDAO();

        if ("delete".equals(action)) {
            int userId = Integer.parseInt(request.getParameter("userId"));
            dao.deleteUser(userId);
            response.sendRedirect("manage-users.jsp?success=User deleted successfully.");

        } else if ("unlock".equals(action)) {
            int userId = Integer.parseInt(request.getParameter("userId"));
            dao.unlockUser(userId);
            response.sendRedirect("manage-users.jsp?success=User account unlocked successfully.");

        } else if ("lock".equals(action)) {
            int userId = Integer.parseInt(request.getParameter("userId"));
            dao.lockUserById(userId);
            response.sendRedirect("manage-users.jsp?success=User account locked successfully.");
        }
    }
}