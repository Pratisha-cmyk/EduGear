package com.edugear.dao;

import com.edugear.model.Fine;
import com.edugear.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FineDAO {

    public boolean addFine(int recordId, double amount, String reason) {
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO fines (record_id, amount, reason, is_paid) VALUES (?, ?, ?, 0)"
            );
            ps.setInt(1, recordId);
            ps.setDouble(2, amount);
            ps.setString(3, reason);
            ps.executeUpdate();
            conn.close();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean markAsPaid(int fineId) {
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "UPDATE fines SET is_paid = 1 WHERE fine_id = ?"
            );
            ps.setInt(1, fineId);
            ps.executeUpdate();
            conn.close();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Fine> getFinesByUser(int userId) {
        List<Fine> list = new ArrayList<>();
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT f.* FROM fines f " +
                "JOIN checkout_records cr ON f.record_id = cr.record_id " +
                "WHERE cr.user_id = ?"
            );
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapFine(rs));
            }
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Fine> getAllFines() {
        List<Fine> list = new ArrayList<>();
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT f.*, u.full_name AS user_name, e.name AS equipment_name " +
                "FROM fines f " +
                "JOIN checkout_records cr ON f.record_id = cr.record_id " +
                "JOIN users u ON cr.user_id = u.user_id " +
                "JOIN equipment e ON cr.equipment_id = e.equipment_id " +
                "ORDER BY f.created_at DESC"
            );
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Fine fine = mapFine(rs);
                fine.setUserName(rs.getString("user_name"));
                fine.setEquipmentName(rs.getString("equipment_name"));
                list.add(fine);
            }
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    private Fine mapFine(ResultSet rs) throws SQLException {
        Fine fine = new Fine();
        fine.setFineId(rs.getInt("fine_id"));
        fine.setRecordId(rs.getInt("record_id"));
        fine.setAmount(rs.getDouble("amount"));
        fine.setReason(rs.getString("reason"));
        fine.setPaid(rs.getInt("is_paid") == 1);
        fine.setCreatedAt(rs.getTimestamp("created_at"));
        return fine;
    }
}