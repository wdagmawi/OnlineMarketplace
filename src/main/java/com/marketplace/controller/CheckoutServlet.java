
package com.marketplace.controller;

import com.marketplace.dao.CartDAO;
import com.marketplace.dao.OrderDAO;
import com.marketplace.model.CartItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/customer/checkout")
public class CheckoutServlet extends HttpServlet {

    private CartDAO cartDAO;
    private OrderDAO orderDAO;

    @Override
    public void init() {
        cartDAO = new CartDAO();
        orderDAO = new OrderDAO();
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

        if (items.isEmpty()) {
            response.sendRedirect(
                    request.getContextPath() + "/customer/cart");
            return;
        }

        BigDecimal total = BigDecimal.ZERO;

        for (CartItem item : items) {
            total = total.add(item.getSubtotal());
        }

        request.setAttribute("cartItems", items);
        request.setAttribute("total", total);

        request.getRequestDispatcher(
                "/WEB-INF/views/checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        int customerId = (Integer) session.getAttribute("userId");
        String shippingAddress = request.getParameter("shippingAddress");

        int orderId = orderDAO.placeOrder(customerId, shippingAddress);

        if (orderId > 0) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/customer/orders?success=" + orderId);
        } else {
            request.setAttribute(
                    "errorMessage",
                    "Order could not be placed. Please check your cart and product stock.");

            doGet(request, response);
        }
    }
}
