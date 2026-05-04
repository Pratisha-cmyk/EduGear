package com.edugear.service;

import com.edugear.dao.EquipmentDAO;
import com.edugear.model.Equipment;
import java.util.List;

public class EquipmentService {

    private EquipmentDAO equipmentDAO = new EquipmentDAO();

    public List<Equipment> getAllEquipment() {
        return equipmentDAO.getAllEquipment();
    }

    public List<Equipment> getAvailableEquipment() {
        List<Equipment> all = equipmentDAO.getAllEquipment();
        all.removeIf(e -> !"available".equals(e.getStatus()));
        return all;
    }

    public List<Equipment> searchEquipment(String keyword) {
        List<Equipment> all = equipmentDAO.getAllEquipment();
        if (keyword == null || keyword.trim().isEmpty()) return all;
        String k = keyword.toLowerCase();
        all.removeIf(e -> !e.getName().toLowerCase().contains(k) && !e.getCategory().toLowerCase().contains(k));
        return all;
    }

    public Equipment getEquipmentById(int id) {
        return equipmentDAO.getEquipmentById(id);
    }

    public List<Equipment> getRecentEquipment(int limit) {
        return equipmentDAO.getRecentEquipment(limit);
    }

    public boolean addEquipment(String name, String category, String description, String serialNumber, String status) {
        if (name == null || name.trim().isEmpty() ||
            category == null || category.trim().isEmpty() ||
            serialNumber == null || serialNumber.trim().isEmpty()) {
            return false;
        }
        equipmentDAO.addEquipment(name.trim(), category.trim(), description.trim(), serialNumber.trim(), status);
        return true;
    }

    public void updateEquipment(int id, String name, String category, String description, String serialNumber, String status) {
        equipmentDAO.updateEquipment(id, name.trim(), category.trim(), description.trim(), serialNumber.trim(), status);
    }

    public void deleteEquipment(int id) {
        equipmentDAO.deleteEquipment(id);
    }

    public void setMaintenance(int id) {
        equipmentDAO.updateEquipment(id,
            equipmentDAO.getEquipmentById(id).getName(),
            equipmentDAO.getEquipmentById(id).getCategory(),
            equipmentDAO.getEquipmentById(id).getDescription(),
            equipmentDAO.getEquipmentById(id).getSerialNumber(),
            "maintenance"
        );
    }

    public void setAvailable(int id) {
        equipmentDAO.updateEquipment(id,
            equipmentDAO.getEquipmentById(id).getName(),
            equipmentDAO.getEquipmentById(id).getCategory(),
            equipmentDAO.getEquipmentById(id).getDescription(),
            equipmentDAO.getEquipmentById(id).getSerialNumber(),
            "available"
        );
    }
}