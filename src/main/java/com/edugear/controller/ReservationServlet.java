package com.edugear.controller;

import com.edugear.dao.ReservationDAO;
import com.edugear.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/ReservationServlet")
public class ReservationServlet extends HttpServlet {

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
        ReservationDAO dao = new ReservationDAO();

        if ("reserve".equals(action)) {
            int equipmentId = Integer.parseInt(request.getParameter("equipmentId"));
            boolean success = dao.makeReservation(user.getUserId(), equipmentId);
            if (success) {
                response.sendRedirect("my-reservations.jsp?success=Equipment reserved successfully.");
            } else {
                response.sendRedirect("my-reservations.jsp?error=You already have a pending reservation for this equipment.");
            }

        } else if ("cancel".equals(action)) {
            int reservationId = Integer.parseInt(request.getParameter("reservationId"));
            boolean success = dao.cancelReservation(reservationId);
            if (success) {
                response.sendRedirect("my-reservations.jsp?success=Reservation cancelled successfully.");
            } else {
                response.sendRedirect("my-reservations.jsp?error=Could not cancel reservation.");
            }

        } else if ("approve".equals(action) && "admin".equals(user.getRole())) {
            int reservationId = Integer.parseInt(request.getParameter("reservationId"));
            boolean success = dao.approveReservation(reservationId);
            if (success) {
                response.sendRedirect("manage-reservations.jsp?success=Reservation approved.");
            } else {
                response.sendRedirect("manage-reservations.jsp?error=Could not approve reservation.");
            }

        } else if ("reject".equals(action) && "admin".equals(user.getRole())) {
            int reservationId = Integer.parseInt(request.getParameter("reservationId"));
            boolean success = dao.rejectReservation(reservationId);
            if (success) {
                response.sendRedirect("manage-reservations.jsp?success=Reservation rejected.");
            } else {
                response.sendRedirect("manage-reservations.jsp?error=Could not reject reservation.");
            }
        }
    }
}