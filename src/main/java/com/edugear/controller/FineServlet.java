package com.edugear.controller;

import com.edugear.dao.FineDAO;
import com.edugear.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/FineServlet")
public class FineServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedUser");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        FineDAO dao = new FineDAO();

        if ("add".equals(action) && "admin".equals(user.getRole())) {
            int recordId = Integer.parseInt(request.getParameter("recordId"));
            double amount = Double.parseDouble(request.getParameter("amount"));
            String reason = request.getParameter("reason");

            if (reason == null || reason.trim().isEmpty()) {
                response.sendRedirect("manage-fines.jsp?error=Reason cannot be empty.");
                return;
            }

            boolean success = dao.addFine(recordId, amount, reason.trim());
            if (success) {
                response.sendRedirect("manage-fines.jsp?success=Fine added successfully.");
            } else {
                response.sendRedirect("manage-fines.jsp?error=Could not add fine. Please try again.");
            }

        } else if ("markpaid".equals(action) && "admin".equals(user.getRole())) {
            int fineId = Integer.parseInt(request.getParameter("fineId"));
            boolean success = dao.markAsPaid(fineId);
            if (success) {
                response.sendRedirect("manage-fines.jsp?success=Fine marked as paid.");
            } else {
                response.sendRedirect("manage-fines.jsp?error=Could not update fine. Please try again.");
            }
        }
    }
}