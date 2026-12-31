
package com.marketplace.controller;

import com.marketplace.dao.ProductDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/customer/products")
public class CustomerProductServlet extends HttpServlet {

    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");
        String categoryParam = request.getParameter("categoryId");

        int categoryId = 0;

        try {
            if (categoryParam != null && !categoryParam.isEmpty()) {
                categoryId = Integer.parseInt(categoryParam);
                if (categoryId < 0) {
                    categoryId = 0;
                }
            }
        } catch (NumberFormatException e) {
            categoryId = 0;
        }

        request.setAttribute(
                "products",
                productDAO.searchProducts(keyword, categoryId)
        );

        request.setAttribute(
                "categories",
                productDAO.getAllCategories()
        );

        request.setAttribute("keyword", keyword);
        request.setAttribute("selectedCategory", categoryId);

        request.getRequestDispatcher(
                "/WEB-INF/views/customer-products.jsp"
        ).forward(request, response);
    }
}
