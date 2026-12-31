

package com.marketplace.dao;

import com.marketplace.model.OrderItem;

import com.marketplace.model.Order;
import com.marketplace.model.OrderItem;

import java.util.List;

import com.marketplace.model.CartItem;
import com.marketplace.util.DBConnection;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    public int placeOrder(int customerId, String shippingAddress) {

        if (shippingAddress == null ||
                shippingAddress.trim().isEmpty()) {
            return 0;
        }

        String cartSql =
                "SELECT cart_id FROM cart WHERE customer_id = ?";

        String itemsSql =
                "SELECT ci.product_id, ci.quantity, " +
                "p.product_name, p.price, p.stock, p.status " +
                "FROM cart_items ci " +
                "JOIN cart c ON ci.cart_id = c.cart_id " +
                "JOIN products p ON ci.product_id = p.product_id " +
                "WHERE c.customer_id = ? FOR UPDATE";

        String orderSql =
                "INSERT INTO orders " +
                "(customer_id, total_amount, shipping_address, order_status) " +
                "VALUES (?, ?, ?, 'PENDING')";

        String orderItemSql =
                "INSERT INTO order_items " +
                "(order_id, product_id, quantity, unit_price) " +
                "VALUES (?, ?, ?, ?)";

        String stockSql =
                "UPDATE products SET stock = stock - ? " +
                "WHERE product_id = ? AND status = 'AVAILABLE' " +
                "AND stock >= ?";

        String paymentSql =
                "INSERT INTO payments " +
                "(order_id, amount, payment_method, payment_status) " +
                "VALUES (?, ?, 'Cash on Delivery', 'PENDING')";

        try (Connection conn = DBConnection.getConnection()) {

            conn.setAutoCommit(false);

            try {
                int cartId;

                // Find customer's cart
                try (PreparedStatement ps =
                             conn.prepareStatement(cartSql)) {

                    ps.setInt(1, customerId);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (!rs.next()) {
                            conn.rollback();
                            return 0;
                        }

                        cartId = rs.getInt("cart_id");
                    }
                }

                // Retrieve and lock cart products
                List<CartItem> items = new ArrayList<>();
                BigDecimal total = BigDecimal.ZERO;

                try (PreparedStatement ps =
                             conn.prepareStatement(itemsSql)) {

                    ps.setInt(1, customerId);

                    try (ResultSet rs = ps.executeQuery()) {

                        while (rs.next()) {

                            if (!"AVAILABLE".equals(
                                    rs.getString("status"))) {
                                throw new SQLException(
                                        "A product is unavailable.");
                            }

                            int quantity = rs.getInt("quantity");
                            int stock = rs.getInt("stock");

                            if (quantity <= 0 || quantity > stock) {
                                throw new SQLException(
                                        "Insufficient product stock.");
                            }

                            CartItem item = new CartItem();

                            item.setProductId(
                                    rs.getInt("product_id"));
                            item.setProductName(
                                    rs.getString("product_name"));
                            item.setQuantity(quantity);
                            item.setStock(stock);
                            item.setPrice(
                                    rs.getBigDecimal("price"));

                            items.add(item);

                            BigDecimal subtotal =
                                    item.getPrice().multiply(
                                            BigDecimal.valueOf(quantity));

                            total = total.add(subtotal);
                        }
                    }
                }

                if (items.isEmpty()) {
                    conn.rollback();
                    return 0;
                }

                // Create order
                int orderId;

                try (PreparedStatement ps =
                             conn.prepareStatement(
                                     orderSql,
                                     Statement.RETURN_GENERATED_KEYS)) {

                    ps.setInt(1, customerId);
                    ps.setBigDecimal(2, total);
                    ps.setString(3, shippingAddress.trim());

                    ps.executeUpdate();

                    try (ResultSet rs = ps.getGeneratedKeys()) {

                        if (!rs.next()) {
                            throw new SQLException(
                                    "Could not create order.");
                        }

                        orderId = rs.getInt(1);
                    }
                }

                // Save order items and reduce stock
                try (PreparedStatement itemPs =
                             conn.prepareStatement(orderItemSql);
                     PreparedStatement stockPs =
                             conn.prepareStatement(stockSql)) {

                    for (CartItem item : items) {

                        itemPs.setInt(1, orderId);
                        itemPs.setInt(2, item.getProductId());
                        itemPs.setInt(3, item.getQuantity());
                        itemPs.setBigDecimal(4, item.getPrice());

                        itemPs.executeUpdate();

                        stockPs.setInt(1, item.getQuantity());
                        stockPs.setInt(2, item.getProductId());
                        stockPs.setInt(3, item.getQuantity());

                        if (stockPs.executeUpdate() != 1) {
                            throw new SQLException(
                                    "Could not update product stock.");
                        }
                    }
                }

                // Create pending Cash on Delivery payment
                try (PreparedStatement ps =
                             conn.prepareStatement(paymentSql)) {

                    ps.setInt(1, orderId);
                    ps.setBigDecimal(2, total);

                    ps.executeUpdate();
                }

                // Clear customer's cart
                String clearSql =
                        "DELETE FROM cart_items WHERE cart_id = ?";

                try (PreparedStatement ps =
                             conn.prepareStatement(clearSql)) {

                    ps.setInt(1, cartId);
                    ps.executeUpdate();
                }

                conn.commit();

                return orderId;

            } catch (SQLException e) {

                conn.rollback();
                e.printStackTrace();

                return 0;

            } finally {
                conn.setAutoCommit(true);
            }

        } catch (SQLException e) {

            e.printStackTrace();
            return 0;
        }
    }

public List<Order> getOrdersByCustomer(int customerId) {

    List<Order> orders = new ArrayList<>();

    String sql = "SELECT * FROM orders " +
                 "WHERE customer_id = ? " +
                 "ORDER BY created_at DESC";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, customerId);

        try (ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Order order = new Order();

                order.setOrderId(rs.getInt("order_id"));
                order.setCustomerId(rs.getInt("customer_id"));
                order.setTotalAmount(rs.getBigDecimal("total_amount"));
                order.setShippingAddress(rs.getString("shipping_address"));
                order.setOrderStatus(rs.getString("order_status"));
                order.setCreatedAt(rs.getTimestamp("created_at"));

                orders.add(order);
            }
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return orders;
}

public Order getOrderById(int orderId, int customerId) {

    String sql = "SELECT * FROM orders " +
                 "WHERE order_id = ? AND customer_id = ?";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, orderId);
        ps.setInt(2, customerId);

        try (ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {

                Order order = new Order();

                order.setOrderId(rs.getInt("order_id"));
                order.setCustomerId(rs.getInt("customer_id"));
                order.setTotalAmount(rs.getBigDecimal("total_amount"));
                order.setShippingAddress(rs.getString("shipping_address"));
                order.setOrderStatus(rs.getString("order_status"));
                order.setCreatedAt(rs.getTimestamp("created_at"));

                return order;
            }
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return null;
}
public List<OrderItem> getOrderItems(int orderId) {

    List<OrderItem> items = new ArrayList<>();

    String sql = "SELECT oi.product_id, p.product_name, oi.quantity " +
                 "FROM order_items oi " +
                 "JOIN products p ON oi.product_id = p.product_id " +
                 "WHERE oi.order_id = ?";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, orderId);

        try (ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {

                OrderItem item = new OrderItem();

                item.setProductId(rs.getInt("product_id"));
                item.setProductName(rs.getString("product_name"));
                item.setQuantity(rs.getInt("quantity"));

                items.add(item);
            }
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return items;
}
// Get all orders for admin
public List<Order> getAllOrders() {

    List<Order> orders = new ArrayList<>();

    String sql = "SELECT * FROM orders ORDER BY created_at DESC";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {

            Order order = new Order();

            order.setOrderId(rs.getInt("order_id"));
            order.setCustomerId(rs.getInt("customer_id"));
            order.setTotalAmount(rs.getBigDecimal("total_amount"));
            order.setShippingAddress(rs.getString("shipping_address"));
            order.setOrderStatus(rs.getString("order_status"));
            order.setCreatedAt(rs.getTimestamp("created_at"));

            orders.add(order);
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return orders;
}

// Update order status by admin
public boolean updateOrderStatus(int orderId, String status) {

    if (!"PENDING".equals(status) &&
        !"CONFIRMED".equals(status) &&
        !"SHIPPED".equals(status) &&
        !"DELIVERED".equals(status) &&
        !"CANCELLED".equals(status)) {
        return false;
    }

    String sql = "UPDATE orders SET order_status = ? WHERE order_id = ?";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setString(1, status);
        ps.setInt(2, orderId);

        return ps.executeUpdate() > 0;

    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}

}
