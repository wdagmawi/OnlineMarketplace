package com.marketplace.controller;

import com.marketplace.dao.CartDAO;
import com.marketplace.model.CartItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.List;

@WebServlet("/customer/cart")
public class CartServlet extends HttpServlet {

    private CartDAO cartDAO;

    @Override
    public void init() {
        cartDAO = new CartDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        int customerId = (Integer) session.getAttribute("userId");

        List<CartItem> items = cartDAO.getCartItems(customerId);

        BigDecimal total = BigDecimal.ZERO;

        for (CartItem item : items) {
            total = total.add(item.getSubtotal());
        }

        request.setAttribute("cartItems", items);
        request.setAttribute("cartTotal", total);
        request.setAttribute("message", request.getParameter("message"));

        request.getRequestDispatcher(
                "/WEB-INF/views/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        int customerId = (Integer) session.getAttribute("userId");

        String action = request.getParameter("action");
        String message;

        try {
            if ("add".equals(action)) {

                int productId = Integer.parseInt(
                        request.getParameter("productId"));

                int quantity = Integer.parseInt(
                        request.getParameter("quantity"));

                boolean success = cartDAO.addToCart(
                        customerId, productId, quantity);

                message = success
                        ? "Product added to cart successfully."
                        : "Could not add product. Check availability and stock.";

            } else if ("update".equals(action)) {

                int cartItemId = Integer.parseInt(
                        request.getParameter("cartItemId"));

                int quantity = Integer.parseInt(
                        request.getParameter("quantity"));

                boolean success = cartDAO.updateCartItem(
                        customerId, cartItemId, quantity);

                message = success
                        ? "Cart updated successfully."
                        : "Could not update quantity. Check available stock.";

            } else if ("remove".equals(action)) {

                int cartItemId = Integer.parseInt(
                        request.getParameter("cartItemId"));

                boolean success = cartDAO.removeCartItem(
                        customerId, cartItemId);

                message = success
                        ? "Product removed from cart."
                        : "Could not remove product.";

            } else {
                message = "Invalid cart action.";
            }

        } catch (NumberFormatException e) {
            message = "Invalid product, cart item, or quantity.";
        }

        String encodedMessage = URLEncoder.encode(
                message, StandardCharsets.UTF_8);

        response.sendRedirect(
                request.getContextPath()
                + "/customer/cart?message=" + encodedMessage);
    }
}