package com.edugear.controller;

import com.edugear.dao.CheckoutDAO;
import com.edugear.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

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
        CheckoutDAO dao = new CheckoutDAO();

        if ("borrow".equals(action)) {
            int equipmentId = Integer.parseInt(request.getParameter("equipmentId"));
            boolean success = dao.checkoutEquipment(user.getUserId(), equipmentId);

            if (success) {
                response.sendRedirect("equipment-list.jsp?success=Equipment borrowed successfully.");
            } else {
                response.sendRedirect("equipment-list.jsp?error=Could not borrow equipment. Please try again.");
            }

        } else if ("return".equals(action)) {
            int recordId = Integer.parseInt(request.getParameter("recordId"));
            int equipmentId = Integer.parseInt(request.getParameter("equipmentId"));
            boolean success = dao.returnEquipment(recordId, equipmentId);

            if (success) {
                response.sendRedirect("my-checkouts.jsp?success=Equipment returned successfully.");
            } else {
                response.sendRedirect("my-checkouts.jsp?error=Could not return equipment. Please try again.");
            }
        }
    }
}