package com.edugear.dao;

import com.edugear.model.Reservation;
import com.edugear.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAO {

    public boolean makeReservation(int userId, int equipmentId) {
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement check = conn.prepareStatement(
                "SELECT reservation_id FROM reservations WHERE user_id = ? AND equipment_id = ? AND status = 'pending'"
            );
            check.setInt(1, userId);
            check.setInt(2, equipmentId);
            ResultSet rs = check.executeQuery();
            if (rs.next()) {
                conn.close();
                return false;
            }
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO reservations (user_id, equipment_id, reservation_date, status) VALUES (?, ?, CURDATE(), 'pending')"
            );
            ps.setInt(1, userId);
            ps.setInt(2, equipmentId);
            ps.executeUpdate();
            conn.close();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean cancelReservation(int reservationId) {
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "UPDATE reservations SET status = 'cancelled' WHERE reservation_id = ?"
            );
            ps.setInt(1, reservationId);
            ps.executeUpdate();
            conn.close();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean approveReservation(int reservationId) {
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "UPDATE reservations SET status = 'approved' WHERE reservation_id = ?"
            );
            ps.setInt(1, reservationId);
            ps.executeUpdate();
            conn.close();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean rejectReservation(int reservationId) {
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "UPDATE reservations SET status = 'rejected' WHERE reservation_id = ?"
            );
            ps.setInt(1, reservationId);
            ps.executeUpdate();
            conn.close();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<Reservation> getReservationsByUser(int userId) {
        List<Reservation> list = new ArrayList<>();
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT r.*, e.name AS equipment_name FROM reservations r " +
                "JOIN equipment e ON r.equipment_id = e.equipment_id " +
                "WHERE r.user_id = ? ORDER BY r.reservation_date DESC"
            );
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Reservation res = mapReservation(rs);
                res.setEquipmentName(rs.getString("equipment_name"));
                list.add(res);
            }
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Reservation> getAllReservations() {
        List<Reservation> list = new ArrayList<>();
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT r.*, e.name AS equipment_name, u.full_name AS user_name FROM reservations r " +
                "JOIN equipment e ON r.equipment_id = e.equipment_id " +
                "JOIN users u ON r.user_id = u.user_id " +
                "ORDER BY r.reservation_date DESC"
            );
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Reservation res = mapReservation(rs);
                res.setEquipmentName(rs.getString("equipment_name"));
                res.setUserName(rs.getString("user_name"));
                list.add(res);
            }
            conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    private Reservation mapReservation(ResultSet rs) throws SQLException {
        Reservation res = new Reservation();
        res.setReservationId(rs.getInt("reservation_id"));
        res.setUserId(rs.getInt("user_id"));
        res.setEquipmentId(rs.getInt("equipment_id"));
        res.setReservationDate(rs.getDate("reservation_date"));
        res.setStatus(rs.getString("status"));
        return res;
    }
}