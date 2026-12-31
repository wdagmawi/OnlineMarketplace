
package com.marketplace.dao;

import com.marketplace.model.Review;
import com.marketplace.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReviewDAO {

    // Check whether the customer has purchased the product
    public boolean hasPurchasedProduct(int customerId, int productId) {

        String sql =
                "SELECT COUNT(*) FROM orders o " +
                "JOIN order_items oi ON o.order_id = oi.order_id " +
                "WHERE o.customer_id = ? " +
                "AND oi.product_id = ? " +
                "AND o.order_status != 'CANCELLED'";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, customerId);
            ps.setInt(2, productId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // Prevent duplicate reviews from the same customer
    public boolean hasReviewedProduct(int customerId, int productId) {

        String sql =
                "SELECT COUNT(*) FROM reviews " +
                "WHERE customer_id = ? AND product_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, customerId);
            ps.setInt(2, productId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // Add a product review
    public boolean addReview(int customerId, int productId,
                             int rating, String comment) {

        if (rating < 1 || rating > 5 ||
                comment == null || comment.trim().isEmpty()) {
            return false;
        }

        if (!hasPurchasedProduct(customerId, productId) ||
                hasReviewedProduct(customerId, productId)) {
            return false;
        }

        String sql =
                "INSERT INTO reviews " +
                "(customer_id, product_id, rating, comment) " +
                "VALUES (?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, customerId);
            ps.setInt(2, productId);
            ps.setInt(3, rating);
            ps.setString(4, comment.trim());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // Retrieve all reviews for a product
    public List<Review> getReviewsByProduct(int productId) {

        List<Review> reviews = new ArrayList<>();

        String sql =
                "SELECT r.*, u.full_name " +
                "FROM reviews r " +
                "JOIN users u ON r.customer_id = u.user_id " +
                "WHERE r.product_id = ? " +
                "ORDER BY r.created_at DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, productId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Review review = new Review();

                    review.setReviewId(rs.getInt("review_id"));
                    review.setCustomerId(rs.getInt("customer_id"));
                    review.setProductId(rs.getInt("product_id"));
                    review.setCustomerName(rs.getString("full_name"));
                    review.setRating(rs.getInt("rating"));
                    review.setComment(rs.getString("comment"));
                    review.setCreatedAt(
                            rs.getTimestamp("created_at"));

                    reviews.add(review);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return reviews;
    }
}
