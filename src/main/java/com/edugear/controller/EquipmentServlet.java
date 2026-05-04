package com.edugear.controller;

import com.edugear.dao.EquipmentDAO;
import com.edugear.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import com.edugear.model.Equipment;

@WebServlet("/EquipmentServlet")
public class EquipmentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedUser");

        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        EquipmentDAO dao = new EquipmentDAO();

        if ("add".equals(action)) {
            String name = request.getParameter("name");
            String category = request.getParameter("category");
            String description = request.getParameter("description");
            String serialNumber = request.getParameter("serialNumber");
            String status = request.getParameter("status");

            if (name == null || name.trim().isEmpty() ||
                category == null || category.trim().isEmpty() ||
                serialNumber == null || serialNumber.trim().isEmpty()) {
                request.setAttribute("error", "Name, category and serial number are required.");
                request.getRequestDispatcher("manage-equipment.jsp").forward(request, response);
                return;
            }

            dao.addEquipment(name.trim(), category.trim(),
                description != null ? description.trim() : "",
                serialNumber.trim(), status);
            response.sendRedirect("manage-equipment.jsp?success=Equipment added successfully.");

        } else if ("delete".equals(action)) {
            int equipmentId = Integer.parseInt(request.getParameter("equipmentId"));
            dao.deleteEquipment(equipmentId);
            response.sendRedirect("manage-equipment.jsp?success=Equipment deleted successfully.");

        } else if ("update".equals(action)) {
            int equipmentId = Integer.parseInt(request.getParameter("equipmentId"));
            String name = request.getParameter("name");
            String category = request.getParameter("category");
            String description = request.getParameter("description");
            String serialNumber = request.getParameter("serialNumber");
            String status = request.getParameter("status");

            if (name == null || name.trim().isEmpty() ||
                category == null || category.trim().isEmpty() ||
                serialNumber == null || serialNumber.trim().isEmpty()) {
                request.setAttribute("error", "Name, category and serial number are required.");
                request.getRequestDispatcher("manage-equipment.jsp").forward(request, response);
                return;
            }

            dao.updateEquipment(equipmentId, name.trim(), category.trim(),
                description != null ? description.trim() : "",
                serialNumber.trim(), status);
            response.sendRedirect("manage-equipment.jsp?success=Equipment updated successfully.");

        } else if ("maintenance".equals(action)) {
            int equipmentId = Integer.parseInt(request.getParameter("equipmentId"));
            Equipment e = dao.getEquipmentById(equipmentId);
            if (e != null) {
                dao.updateEquipment(equipmentId, e.getName(), e.getCategory(),
                    e.getDescription(), e.getSerialNumber(), "maintenance");
            }
            response.sendRedirect("manage-equipment.jsp?success=Equipment marked as under maintenance.");

        } else if ("setavailable".equals(action)) {
            int equipmentId = Integer.parseInt(request.getParameter("equipmentId"));
            Equipment e = dao.getEquipmentById(equipmentId);
            if (e != null) {
                dao.updateEquipment(equipmentId, e.getName(), e.getCategory(),
                    e.getDescription(), e.getSerialNumber(), "available");
            }
            response.sendRedirect("manage-equipment.jsp?success=Equipment marked as available.");
        }
    }
}