
package com.marketplace.controller;

import com.marketplace.dao.OrderDAO;
import com.marketplace.model.Order;
import com.marketplace.model.OrderItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/customer/orders")
public class CustomerOrderServlet extends HttpServlet {

    private OrderDAO orderDAO;

    @Override
    public void init() {
        orderDAO = new OrderDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int customerId = (Integer) session.getAttribute("userId");

        List<Order> orders = orderDAO.getOrdersByCustomer(customerId);

        Map<Integer, List<OrderItem>> orderItemsMap = new HashMap<>();

        for (Order order : orders) {
            orderItemsMap.put(
                order.getOrderId(),
                orderDAO.getOrderItems(order.getOrderId())
            );
        }

        request.setAttribute("orders", orders);
        request.setAttribute("orderItemsMap", orderItemsMap);

        String success = request.getParameter("success");

        if (success != null) {
            request.setAttribute("successMessage",
                "Your order #" + success + " was placed successfully!");
        }

        request.getRequestDispatcher(
            "/WEB-INF/views/customer-orders.jsp"
        ).forward(request, response);
    }
}
