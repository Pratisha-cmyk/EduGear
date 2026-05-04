package com.edugear.controller;

import com.edugear.dao.UserDAO;
import com.edugear.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.UUID;

@WebServlet("/ResetPasswordServlet")
public class ResetPasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        UserDAO dao = new UserDAO();

        if ("requestreset".equals(action)) {
            String email = request.getParameter("email");

            if (email == null || email.trim().isEmpty()) {
                request.setAttribute("error", "Please enter your email.");
                request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
                return;
            }

            User user = dao.getUserByEmail(email.trim());

            if (user == null) {
                request.setAttribute("error", "No account found with that email.");
                request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
                return;
            }

            String token = UUID.randomUUID().toString().replace("-", "").substring(0, 20);
            dao.saveResetToken(email.trim(), token);

            request.setAttribute("success", "Your password reset token is: " + token);
            request.setAttribute("email", email.trim());
            request.getRequestDispatcher("forgot-password.jsp").forward(request, response);

        } else if ("resetpassword".equals(action)) {
            String email = request.getParameter("email");
            String token = request.getParameter("token");
            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");

            if (newPassword == null || newPassword.trim().isEmpty() ||
                token == null || token.trim().isEmpty()) {
                request.setAttribute("error", "All fields are required.");
                request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
                return;
            }

            if (!newPassword.equals(confirmPassword)) {
                request.setAttribute("error", "Passwords do not match.");
                request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
                return;
            }

            if (newPassword.length() < 6) {
                request.setAttribute("error", "Password must be at least 6 characters.");
                request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
                return;
            }

            User user = dao.getUserByResetToken(token.trim());

            if (user == null) {
                request.setAttribute("error", "Invalid reset token.");
                request.getRequestDispatcher("forgot-password.jsp").forward(request, response);
                return;
            }

            dao.updatePassword(user.getEmail(), newPassword.trim());
            request.setAttribute("success", "Password reset successful. You can now login.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}