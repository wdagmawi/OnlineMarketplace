package com.marketplace.dao;

import com.marketplace.model.CartItem;
import com.marketplace.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {

    public boolean addToCart(int customerId, int productId, int quantity) {

        if (quantity <= 0) {
            return false;
        }

        String productSql =
                "SELECT stock FROM products " +
                "WHERE product_id = ? AND status = 'AVAILABLE'";

        String itemSql =
                "SELECT quantity FROM cart_items " +
                "WHERE cart_id = ? AND product_id = ?";

        try (Connection conn = DBConnection.getConnection()) {

            conn.setAutoCommit(false);

            try {
                int stock;

                try (PreparedStatement ps = conn.prepareStatement(productSql)) {
                    ps.setInt(1, productId);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            conn.rollback();
                            return false;
                        }
                        stock = rs.getInt("stock");
                    }
                }

                if (stock <= 0) {
                    conn.rollback();
                    return false;
                }

                int cartId = getOrCreateCartId(conn, customerId);
                int existingQuantity = 0;
                boolean itemExists = false;

                try (PreparedStatement ps = conn.prepareStatement(itemSql)) {
                    ps.setInt(1, cartId);
                    ps.setInt(2, productId);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            existingQuantity = rs.getInt("quantity");
                            itemExists = true;
                        }
                    }
                }

                int newQuantity = existingQuantity + quantity;

                if (newQuantity > stock) {
                    conn.rollback();
                    return false;
                }

                if (itemExists) {
                    String sql =
                            "UPDATE cart_items SET quantity = ? " +
                            "WHERE cart_id = ? AND product_id = ?";

                    try (PreparedStatement ps = conn.prepareStatement(sql)) {
                        ps.setInt(1, newQuantity);
                        ps.setInt(2, cartId);
                        ps.setInt(3, productId);
                        ps.executeUpdate();
                    }

                } else {
                    String sql =
                            "INSERT INTO cart_items (cart_id, product_id, quantity) " +
                            "VALUES (?, ?, ?)";

                    try (PreparedStatement ps = conn.prepareStatement(sql)) {
                        ps.setInt(1, cartId);
                        ps.setInt(2, productId);
                        ps.setInt(3, quantity);
                        ps.executeUpdate();
                    }
                }

                conn.commit();
                return true;

            } catch (SQLException e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private int getOrCreateCartId(Connection conn, int customerId)
            throws SQLException {

        String selectSql =
                "SELECT cart_id FROM cart WHERE customer_id = ?";

        try (PreparedStatement ps = conn.prepareStatement(selectSql)) {
            ps.setInt(1, customerId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("cart_id");
                }
            }
        }

        String insertSql =
                "INSERT INTO cart (customer_id) VALUES (?)";

        try (PreparedStatement ps = conn.prepareStatement(
                insertSql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, customerId);
            ps.executeUpdate();

            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }

        throw new SQLException("Could not create shopping cart.");
    }

    public List<CartItem> getCartItems(int customerId) {

        List<CartItem> items = new ArrayList<>();

        String sql =
                "SELECT ci.cart_item_id, p.product_id, p.product_name, " +
                "p.image_url, p.price, ci.quantity, p.stock " +
                "FROM cart c " +
                "JOIN cart_items ci ON c.cart_id = ci.cart_id " +
                "JOIN products p ON ci.product_id = p.product_id " +
                "WHERE c.customer_id = ? " +
                "ORDER BY ci.cart_item_id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, customerId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    CartItem item = new CartItem();

                    item.setCartItemId(rs.getInt("cart_item_id"));
                    item.setProductId(rs.getInt("product_id"));
                    item.setProductName(rs.getString("product_name"));
                    item.setImageUrl(rs.getString("image_url"));
                    item.setPrice(rs.getBigDecimal("price"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setStock(rs.getInt("stock"));

                    items.add(item);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return items;
    }

    public boolean updateCartItem(
            int customerId, int cartItemId, int quantity) {

        if (quantity <= 0) {
            return false;
        }

        String sql =
                "UPDATE cart_items ci " +
                "JOIN cart c ON ci.cart_id = c.cart_id " +
                "JOIN products p ON ci.product_id = p.product_id " +
                "SET ci.quantity = ? " +
                "WHERE ci.cart_item_id = ? " +
                "AND c.customer_id = ? " +
                "AND p.status = 'AVAILABLE' " +
                "AND p.stock >= ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, quantity);
            ps.setInt(2, cartItemId);
            ps.setInt(3, customerId);
            ps.setInt(4, quantity);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean removeCartItem(int customerId, int cartItemId) {

        String sql =
                "DELETE ci FROM cart_items ci " +
                "JOIN cart c ON ci.cart_id = c.cart_id " +
                "WHERE ci.cart_item_id = ? AND c.customer_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, cartItemId);
            ps.setInt(2, customerId);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public void clearCart(int customerId) {

        String sql =
                "DELETE ci FROM cart_items ci " +
                "JOIN cart c ON ci.cart_id = c.cart_id " +
                "WHERE c.customer_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, customerId);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}