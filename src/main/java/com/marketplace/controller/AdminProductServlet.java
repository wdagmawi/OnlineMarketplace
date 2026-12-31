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
import java.util.List;

@WebServlet("/admin/products")
public class AdminProductServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<Product> products = productDAO.getAllProductsForAdmin();

        request.setAttribute("products", products);

        request.getRequestDispatcher("/WEB-INF/views/admin-products.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            int productId = Integer.parseInt(
                    request.getParameter("productId"));

            boolean deleted = productDAO.deleteProductByAdmin(productId);

            String message = deleted
                    ? "Product deleted successfully."
                    : "Could not delete product.";

            response.sendRedirect(request.getContextPath()
                    + "/admin/products?message="
                    + java.net.URLEncoder.encode(
                            message,
                            java.nio.charset.StandardCharsets.UTF_8));

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/products");
        }
    }
}