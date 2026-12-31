
package com.marketplace.dao;

import java.util.ArrayList;
import java.util.List;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.marketplace.model.User;
import com.marketplace.util.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

public class UserDAO {

    private static final Logger LOGGER =
            Logger.getLogger(UserDAO.class.getName());

    // Register a new user
    public boolean registerUser(User user) {

        String sql = "INSERT INTO users "
                + "(full_name, email, password_hash, phone, role) "
                + "VALUES (?, ?, ?, ?, ?)";

        String hashedPassword = BCrypt.hashpw(
                user.getPassword(),
                BCrypt.gensalt(12)
        );

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, user.getFullName());
            stmt.setString(2, user.getEmail());
            stmt.setString(3, hashedPassword);
            stmt.setString(4, user.getPhone());
            stmt.setString(5, user.getRole());

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "User registration failed.", e);
            return false;
        }
    }

    // Authenticate an existing user
    public User authenticateUser(String email, String password) {

        String sql = "SELECT user_id, full_name, email, password_hash, "
                + "role, status FROM users WHERE email = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, email);

            try (ResultSet rs = stmt.executeQuery()) {

                if (rs.next()) {

                    String hashedPassword = rs.getString("password_hash");
                    String status = rs.getString("status");

                    // Reject blocked accounts
                    if (!"ACTIVE".equals(status)) {
                        return null;
                    }

                    // Verify password using BCrypt
                    if (BCrypt.checkpw(password, hashedPassword)) {

                        User user = new User();

                        user.setUserId(rs.getInt("user_id"));
                        user.setFullName(rs.getString("full_name"));
                        user.setEmail(rs.getString("email"));
                        user.setRole(rs.getString("role"));
                        user.setStatus(status);

                        return user;
                    }
                }
            }

        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "User authentication failed.", e);
        }

        return null;
    }

public List<User> getAllUsers() {

    List<User> users = new ArrayList<>();

    String sql = "SELECT user_id, full_name, email, phone, role, status "
               + "FROM users ORDER BY user_id DESC";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql);
         ResultSet rs = stmt.executeQuery()) {

        while (rs.next()) {
            User user = new User();

            user.setUserId(rs.getInt("user_id"));
            user.setFullName(rs.getString("full_name"));
            user.setEmail(rs.getString("email"));
            user.setPhone(rs.getString("phone"));
            user.setRole(rs.getString("role"));
            user.setStatus(rs.getString("status"));

            users.add(user);
        }

    } catch (SQLException e) {
        LOGGER.log(Level.SEVERE, "Could not retrieve users.", e);
    }

    return users;
}

public boolean updateUserStatus(int userId, String status) {

    if (!"ACTIVE".equals(status) && !"BLOCKED".equals(status)) {
        return false;
    }

    String sql = "UPDATE users SET status = ? "
               + "WHERE user_id = ? AND role != 'ADMIN'";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {

        stmt.setString(1, status);
        stmt.setInt(2, userId);

        return stmt.executeUpdate() > 0;

    } catch (SQLException e) {
        LOGGER.log(Level.SEVERE, "Could not update user status.", e);
        return false;
    }
}

}
