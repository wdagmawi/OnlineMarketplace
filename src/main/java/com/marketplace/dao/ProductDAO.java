
package com.marketplace.dao;

import com.marketplace.model.Product;
import com.marketplace.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {

    // Add product
    public boolean addProduct(Product product) {

        String sql = "INSERT INTO products "
                + "(seller_id, category_id, product_name, description, "
                + "price, stock, image_url, status) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, product.getSellerId());
            stmt.setInt(2, product.getCategoryId());
            stmt.setString(3, product.getProductName());
            stmt.setString(4, product.getDescription());
            stmt.setBigDecimal(5, product.getPrice());
            stmt.setInt(6, product.getStock());
            stmt.setString(7, product.getImageUrl());
            stmt.setString(8, product.getStatus());

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get products belonging to one seller
    public List<Product> getProductsBySeller(int sellerId) {

        List<Product> products = new ArrayList<>();

        String sql = "SELECT * FROM products WHERE seller_id = ? "
                + "ORDER BY created_at DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, sellerId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    products.add(mapProduct(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return products;
    }

    // Update product (seller ownership checked)
    public boolean updateProduct(Product product) {

        String sql = "UPDATE products SET category_id = ?, "
                + "product_name = ?, description = ?, price = ?, "
                + "stock = ?, image_url = ?, status = ? "
                + "WHERE product_id = ? AND seller_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, product.getCategoryId());
            stmt.setString(2, product.getProductName());
            stmt.setString(3, product.getDescription());
            stmt.setBigDecimal(4, product.getPrice());
            stmt.setInt(5, product.getStock());
            stmt.setString(6, product.getImageUrl());
            stmt.setString(7, product.getStatus());
            stmt.setInt(8, product.getProductId());
            stmt.setInt(9, product.getSellerId());

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Delete product (seller ownership checked)
    public boolean deleteProduct(int productId, int sellerId) {

        String sql = "DELETE FROM products "
                + "WHERE product_id = ? AND seller_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, productId);
            stmt.setInt(2, sellerId);

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get all categories
    public List<String[]> getAllCategories() {

        List<String[]> categories = new ArrayList<>();

        String sql = "SELECT category_id, category_name "
                + "FROM categories ORDER BY category_name";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                categories.add(new String[]{
                        rs.getString("category_id"),
                        rs.getString("category_name")
                });
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return categories;
    }

    // Retrieve one product belonging to a seller
    public Product getProductById(int productId, int sellerId) {

        String sql = "SELECT * FROM products "
                + "WHERE product_id = ? AND seller_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, productId);
            stmt.setInt(2, sellerId);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapProduct(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    // Get all available products for customers
    public List<Product> getAllAvailableProducts() {

        List<Product> products = new ArrayList<>();

        String sql = "SELECT * FROM products "
                   + "WHERE status = 'AVAILABLE' "
                   + "ORDER BY created_at DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                products.add(mapProduct(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return products;
    }

    // Search products by name and category
    public List<Product> searchProducts(String keyword, int categoryId) {

        List<Product> products = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT * FROM products WHERE status = 'AVAILABLE' "
        );

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append("AND product_name LIKE ? ");
        }

        if (categoryId > 0) {
            sql.append("AND category_id = ? ");
        }

        sql.append("ORDER BY created_at DESC");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql.toString())) {

            int parameterIndex = 1;

            if (keyword != null && !keyword.trim().isEmpty()) {
                stmt.setString(parameterIndex++, "%" + keyword.trim() + "%");
            }

            if (categoryId > 0) {
                stmt.setInt(parameterIndex, categoryId);
            }

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    products.add(mapProduct(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return products;
    }
    // Get all products for admin
public List<Product> getAllProductsForAdmin() {

    List<Product> products = new ArrayList<>();

    String sql = "SELECT * FROM products ORDER BY created_at DESC";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql);
         ResultSet rs = stmt.executeQuery()) {

        while (rs.next()) {
            products.add(mapProduct(rs));
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return products;
}

// Delete product by admin
public boolean deleteProductByAdmin(int productId) {

    String sql = "DELETE FROM products WHERE product_id = ?";

    try (Connection conn = DBConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {

        stmt.setInt(1, productId);

        return stmt.executeUpdate() > 0;

    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}


    private Product mapProduct(ResultSet rs) throws SQLException {

        Product product = new Product();

        product.setProductId(rs.getInt("product_id"));
        product.setSellerId(rs.getInt("seller_id"));
        product.setCategoryId(rs.getInt("category_id"));
        product.setProductName(rs.getString("product_name"));
        product.setDescription(rs.getString("description"));
        product.setPrice(rs.getBigDecimal("price"));
        product.setStock(rs.getInt("stock"));
        product.setImageUrl(rs.getString("image_url"));
        product.setStatus(rs.getString("status"));

        return product;
    }
}
