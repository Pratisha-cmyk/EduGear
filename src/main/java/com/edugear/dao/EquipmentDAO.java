package com.edugear.dao;

import java.sql.*;
import java.util.*;
import com.edugear.model.Equipment;
import com.edugear.util.DBConnection;

public class EquipmentDAO {

    public List<Equipment> getAllEquipment() {
        List<Equipment> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM equipment");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapEquipment(rs));
            }
            con.close();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return list;
    }

    public Equipment getEquipmentById(int id) {
        Equipment e = null;
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM equipment WHERE equipment_id = ?");
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                e = mapEquipment(rs);
            }
            con.close();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return e;
    }

    public List<Equipment> getRecentEquipment(int limit) {
        List<Equipment> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM equipment ORDER BY equipment_id DESC LIMIT ?"
            );
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapEquipment(rs));
            }
            con.close();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return list;
    }

    public void addEquipment(String name, String category, String description, String serialNumber, String status) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO equipment (name, category, description, serial_number, status) VALUES (?, ?, ?, ?, ?)"
            );
            ps.setString(1, name);
            ps.setString(2, category);
            ps.setString(3, description);
            ps.setString(4, serialNumber);
            ps.setString(5, status);
            ps.executeUpdate();
            con.close();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    public void updateEquipment(int id, String name, String category, String description, String serialNumber, String status) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE equipment SET name=?, category=?, description=?, serial_number=?, status=? WHERE equipment_id=?"
            );
            ps.setString(1, name);
            ps.setString(2, category);
            ps.setString(3, description);
            ps.setString(4, serialNumber);
            ps.setString(5, status);
            ps.setInt(6, id);
            ps.executeUpdate();
            con.close();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    public void deleteEquipment(int id) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM equipment WHERE equipment_id=?");
            ps.setInt(1, id);
            ps.executeUpdate();
            con.close();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    private Equipment mapEquipment(ResultSet rs) throws SQLException {
        Equipment e = new Equipment();
        e.setEquipmentId(rs.getInt("equipment_id"));
        e.setName(rs.getString("name"));
        e.setCategory(rs.getString("category"));
        e.setDescription(rs.getString("description"));
        e.setSerialNumber(rs.getString("serial_number"));
        e.setStatus(rs.getString("status"));
        return e;
    }
}