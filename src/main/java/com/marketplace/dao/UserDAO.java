
package com.marketplace.dao;

import java.util.logging.Level;
import java.util.logging.Logger;

import com.marketplace.model.User;
import com.marketplace.util.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class UserDAO {
    private static final Logger LOGGER =
        Logger.getLogger(UserDAO.class.getName());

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
    e.printStackTrace();
    return false;
}
    }
}
