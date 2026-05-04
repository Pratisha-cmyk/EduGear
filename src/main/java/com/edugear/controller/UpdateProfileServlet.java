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

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedUser");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if (fullName == null || fullName.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty()) {
            request.setAttribute("error", "Full name and phone cannot be empty.");
            request.getRequestDispatcher("edit-profile.jsp").forward(request, response);
            return;
        }

        if (!fullName.matches("[a-zA-Z ]+")) {
            request.setAttribute("error", "Full name must contain letters only.");
            request.getRequestDispatcher("edit-profile.jsp").forward(request, response);
            return;
        }

        if (!phone.matches("[0-9]{10}")) {
            request.setAttribute("error", "Phone must be 10 digits.");
            request.getRequestDispatcher("edit-profile.jsp").forward(request, response);
            return;
        }

        UserDAO dao = new UserDAO();
        dao.updateProfile(user.getUserId(), fullName.trim(), phone.trim());

        // update session with new details
        user.setFullName(fullName.trim());
        user.setPhone(phone.trim());

        // handle password change if provided
        if (newPassword != null && !newPassword.trim().isEmpty()) {
            if (!newPassword.equals(confirmPassword)) {
                request.setAttribute("error", "Passwords do not match.");
                request.getRequestDispatcher("edit-profile.jsp").forward(request, response);
                return;
            }
            if (newPassword.length() < 6) {
                request.setAttribute("error", "Password must be at least 6 characters.");
                request.getRequestDispatcher("edit-profile.jsp").forward(request, response);
                return;
            }
            dao.updatePassword(user.getEmail(), newPassword.trim());
        }

        session.setAttribute("loggedUser", user);
        request.setAttribute("success", "Profile updated successfully.");
        request.getRequestDispatcher("edit-profile.jsp").forward(request, response);
    }
}