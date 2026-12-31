
package com.marketplace.controller;

import com.marketplace.dao.ProductDAO;
import com.marketplace.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/seller/products")
public class SellerProductServlet extends HttpServlet {

    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int sellerId = (Integer) session.getAttribute("userId");

        request.setAttribute(
                "products",
                productDAO.getProductsBySeller(sellerId)
        );

        request.setAttribute(
                "categories",
                productDAO.getAllCategories()
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/seller-products.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int sellerId = (Integer) session.getAttribute("userId");
        String action = request.getParameter("action");

        try {
            if ("add".equals(action)) {

                Product product = new Product();

                // Always use the logged-in seller's ID.
                product.setSellerId(sellerId);
                product.setCategoryId(
                        Integer.parseInt(request.getParameter("categoryId"))
                );
                product.setProductName(
                        request.getParameter("productName").trim()
                );
                product.setDescription(
                        request.getParameter("description")
                );
                product.setPrice(
                        new BigDecimal(request.getParameter("price"))
                );
                product.setStock(
                        Integer.parseInt(request.getParameter("stock"))
                );
                product.setImageUrl(
                        request.getParameter("imageUrl")
                );
                product.setStatus("AVAILABLE");

                if (product.getProductName().isEmpty()
                        || product.getPrice().compareTo(BigDecimal.ZERO) <= 0
                        || product.getStock() < 0) {
                    response.sendRedirect(
                            request.getContextPath()
                                    + "/seller/products?error=invalid"
                    );
                    return;
                }

                boolean success = productDAO.addProduct(product);

                response.sendRedirect(
                        request.getContextPath()
                                + "/seller/products?message="
                                + (success ? "added" : "failed")
                );

            } else if ("delete".equals(action)) {

                int productId = Integer.parseInt(
                        request.getParameter("productId")
                );

                boolean success = productDAO.deleteProduct(
                        productId, sellerId
                );

                response.sendRedirect(
                        request.getContextPath()
                                + "/seller/products?message="
                                + (success ? "deleted" : "failed")
                );

            } else {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid action."
                );
            }

        } catch (NumberFormatException | NullPointerException e) {
            response.sendRedirect(
                    request.getContextPath()
                            + "/seller/products?error=invalid"
            );
        }
    }
}
