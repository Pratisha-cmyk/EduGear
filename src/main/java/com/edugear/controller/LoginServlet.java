package com.edugear.controller;

import com.edugear.model.User;
import com.edugear.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Email and password cannot be empty.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        UserDAO userDAO = new UserDAO();

        // get user by email first to check if account is locked
        User userByEmail = userDAO.getUserByEmail(email.trim());

        if (userByEmail == null) {
            request.setAttribute("error", "Invalid email or password.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        if (userByEmail.isLocked()) {
            request.setAttribute("error", "Your account is locked. Please contact admin.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // now check password
        User user = userDAO.getUserByEmailAndPassword(email.trim(), password.trim());

        if (user == null) {
            userDAO.incrementFailedAttempts(email.trim());
            User updated = userDAO.getUserByEmail(email.trim());
            int attemptsLeft = 5 - updated.getFailedAttempts();

            if (attemptsLeft <= 0) {
                request.setAttribute("error", "Your account is now locked due to too many failed attempts.");
            } else {
                request.setAttribute("error", "Invalid email or password. " + attemptsLeft + " attempt(s) remaining.");
            }
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // successful login, reset failed attempts
        userDAO.resetFailedAttempts(email.trim());

        HttpSession session = request.getSession();
        session.setAttribute("loggedUser", user);

        if (user.getRole().equals("admin")) {
            response.sendRedirect("admin-dashboard.jsp");
        } else {
            response.sendRedirect("user-dashboard.jsp");
        }
    }
}