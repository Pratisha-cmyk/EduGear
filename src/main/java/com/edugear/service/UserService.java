package com.edugear.service;

import com.edugear.dao.UserDAO;
import com.edugear.model.User;
import java.util.List;

public class UserService {

    private UserDAO userDAO = new UserDAO();

    public User getUserByEmail(String email) {
        return userDAO.getUserByEmail(email);
    }

    public User login(String email, String password) {
        if (email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            return null;
        }
        return userDAO.getUserByEmailAndPassword(email.trim(), password.trim());
    }

    public boolean register(String fullName, String email, String phone, String password, String confirmPassword) {
        if (fullName == null || fullName.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            return false;
        }
        if (!fullName.matches("[a-zA-Z ]+")) return false;
        if (!phone.matches("[0-9]{10}")) return false;
        if (!password.equals(confirmPassword)) return false;
        if (password.length() < 6) return false;
        if (userDAO.emailExists(email.trim())) return false;
        if (userDAO.phoneExists(phone.trim())) return false;
        return userDAO.registerUser(fullName.trim(), email.trim(), phone.trim(), password.trim());
    }

    public boolean updateProfile(int userId, String fullName, String phone) {
        if (fullName == null || fullName.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty()) {
            return false;
        }
        if (!fullName.matches("[a-zA-Z ]+")) return false;
        if (!phone.matches("[0-9]{10}")) return false;
        return userDAO.updateProfile(userId, fullName.trim(), phone.trim());
    }

    public boolean updatePassword(String email, String newPassword, String confirmPassword) {
        if (newPassword == null || newPassword.trim().isEmpty()) return false;
        if (!newPassword.equals(confirmPassword)) return false;
        if (newPassword.length() < 6) return false;
        return userDAO.updatePassword(email, newPassword.trim());
    }

    public List<User> getAllStudents() {
        return userDAO.getAllUsers();
    }

    public void deleteUser(int userId) {
        userDAO.deleteUser(userId);
    }

    public void lockUser(int userId) {
        userDAO.lockUserById(userId);
    }

    public void unlockUser(int userId) {
        userDAO.unlockUser(userId);
    }

    public void incrementFailedAttempts(String email) {
        userDAO.incrementFailedAttempts(email);
    }

    public void resetFailedAttempts(String email) {
        userDAO.resetFailedAttempts(email);
    }

    public boolean saveResetToken(String email, String token) {
        return userDAO.saveResetToken(email, token);
    }

    public User getUserByResetToken(String token) {
        return userDAO.getUserByResetToken(token);
    }
}