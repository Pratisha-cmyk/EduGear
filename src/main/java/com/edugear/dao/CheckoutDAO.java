package com.edugear.dao;

import com.edugear.model.CheckoutRecord;
import com.edugear.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CheckoutDAO {

    public boolean checkoutEquipment(int userId, int equipmentId) {
        try {
            Connection conn = DBConnection.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO checkout_records (user_id, equipment_id, checkout_date, due_date, status) " +
                "VALUES (?, ?, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 7 DAY), 'borrowed')"
            );
            ps.setInt(1, userId);
            ps.setInt(2, equipmentId);
            ps.executeUpdate();

            PreparedStatement ps2 = conn.prepareStatement(
                "UPDATE equipment SET status = 'borrowed' WHERE equipment_id = ?"
            );
            ps2.setInt(1, equipmentId);
            ps2.executeUpdate();

            conn.close();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean returnEquipment(int recordId, int equipmentId) {
        try {
            Connection conn = DBConnection.getConnection();

            PreparedStatement ps = conn.prepareStatement(
                "UPDATE checkout_records SET return_date = CURDATE(), status = 'returned' WHERE record_id = ?"
            );
            ps.setInt(1, recordId);
            ps.executeUpdate();

            PreparedStatement ps2 = conn.prepareStatement(
                "UPDATE equipment SET status = 'available' WHERE equipment_id = ?"
            );
            ps2.setInt(1, equipmentId);
            ps2.executeUpdate();

            conn.close();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<CheckoutRecord> getCheckoutsByUser(int userId) {
        List<CheckoutRecord> list = new ArrayList<>();
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT cr.*, e.name AS equipment_name FROM checkout_records cr " +
                "JOIN equipment e ON cr.equipment_id = e.equipment_id " +
                "WHERE cr.user_id = ? ORDER BY cr.created_at DESC"
            );
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                CheckoutRecord record = mapRecord(rs);
                record.setEquipmentName(rs.getString("equipment_name"));
                list.add(record);
            }
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<CheckoutRecord> getAllCheckouts() {
        List<CheckoutRecord> list = new ArrayList<>();
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT cr.*, e.name AS equipment_name, u.full_name AS user_name " +
                "FROM checkout_records cr " +
                "JOIN equipment e ON cr.equipment_id = e.equipment_id " +
                "JOIN users u ON cr.user_id = u.user_id " +
                "ORDER BY cr.created_at DESC"
            );
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                CheckoutRecord record = mapRecord(rs);
                record.setEquipmentName(rs.getString("equipment_name"));
                record.setUserName(rs.getString("user_name"));
                list.add(record);
            }
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public CheckoutRecord getCheckoutById(int recordId) {
        CheckoutRecord record = null;
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT cr.*, e.name AS equipment_name FROM checkout_records cr " +
                "JOIN equipment e ON cr.equipment_id = e.equipment_id " +
                "WHERE cr.record_id = ?"
            );
            ps.setInt(1, recordId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                record = mapRecord(rs);
                record.setEquipmentName(rs.getString("equipment_name"));
            }
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return record;
    }

    private CheckoutRecord mapRecord(ResultSet rs) throws SQLException {
        CheckoutRecord record = new CheckoutRecord();
        record.setRecordId(rs.getInt("record_id"));
        record.setUserId(rs.getInt("user_id"));
        record.setEquipmentId(rs.getInt("equipment_id"));
        record.setCheckoutDate(rs.getDate("checkout_date"));
        record.setDueDate(rs.getDate("due_date"));
        record.setReturnDate(rs.getDate("return_date"));
        record.setStatus(rs.getString("status"));
        return record;
    }
}