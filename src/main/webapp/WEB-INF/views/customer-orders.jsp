
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.marketplace.model.Order" %>
<%@ page import="com.marketplace.model.OrderItem" %>

<%
    List<Order> orders =
        (List<Order>) request.getAttribute("orders");

    String successMessage =
        (String) request.getAttribute("successMessage");

    Map<Integer, List<OrderItem>> orderItemsMap =
        (Map<Integer, List<OrderItem>>) request.getAttribute("orderItemsMap");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders - MarketHub</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f5f7fb;
            color: #1e293b;
        }

        nav {
            background: #111c35;
            padding: 18px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .brand {
            color: white;
            font-size: 23px;
            font-weight: 800;
            text-decoration: none;
        }

        .nav-links {
            display: flex;
            gap: 22px;
            flex-wrap: wrap;
        }

        .nav-links a {
            color: #dbe4f5;
            text-decoration: none;
            font-size: 14px;
        }

        .nav-links a:hover {
            color: white;
        }

        .container {
            max-width: 1050px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .heading {
            margin-bottom: 28px;
        }

        .heading h1 {
            margin: 0 0 8px;
            font-size: 30px;
            color: #111c35;
        }

        .heading p {
            color: #64748b;
            margin: 0;
        }

        .success {
            background: #dcfce7;
            color: #166534;
            border: 1px solid #bbf7d0;
            padding: 14px 18px;
            border-radius: 10px;
            margin-bottom: 22px;
        }

        .order {
            background: white;
            padding: 25px;
            border: 1px solid #e9edf4;
            border-radius: 15px;
            margin-bottom: 22px;
            box-shadow: 0 5px 20px rgba(15, 23, 42, 0.04);
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            padding-bottom: 18px;
            border-bottom: 1px solid #edf0f5;
        }

        .order-header h3 {
            margin: 0;
            color: #111c35;
            font-size: 20px;
        }

        .status {
            display: inline-block;
            padding: 7px 13px;
            background: #dbeafe;
            color: #1e40af;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
        }

        .order-details {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 18px;
            padding: 20px 0;
        }

        .detail-label {
            display: block;
            color: #8490a3;
            font-size: 12px;
            margin-bottom: 6px;
        }

        .detail-value {
            color: #26344b;
            font-weight: 600;
            font-size: 14px;
            overflow-wrap: anywhere;
        }

        .products-heading {
            margin: 8px 0 14px;
            color: #111c35;
            font-size: 16px;
        }

        .product-item {
            padding: 15px;
            background: #f8faff;
            border: 1px solid #edf0f5;
            border-radius: 10px;
            margin-bottom: 10px;
        }

        .product-name {
            color: #26344b;
            font-weight: 700;
        }

        .product-quantity {
            display: block;
            margin-top: 5px;
            color: #8490a3;
            font-size: 13px;
        }

        .review-link {
            display: inline-block;
            margin-top: 9px;
            color: #2563eb;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
        }

        .review-link:hover {
            text-decoration: underline;
        }

        .empty {
            background: white;
            padding: 55px 25px;
            text-align: center;
            border: 1px solid #e9edf4;
            border-radius: 15px;
        }

        .empty h2 {
            color: #111c35;
            margin-bottom: 10px;
        }

        .empty p {
            color: #64748b;
        }

        .button {
            display: inline-block;
            background: #2563eb;
            color: white;
            padding: 12px 20px;
            border-radius: 9px;
            text-decoration: none;
            font-weight: 600;
            margin-top: 12px;
        }

        .button:hover {
            background: #1d4ed8;
        }

        @media (max-width: 600px) {
            .order-details {
                grid-template-columns: 1fr;
            }

            .order {
                padding: 18px;
            }

            .container {
                margin: 25px auto;
            }
        }
    </style>
</head>

<body>

<nav>
    <a class="brand"
       href="<%= request.getContextPath() %>/customer/dashboard">
        MarketHub
    </a>

    <div class="nav-links">
        <a href="<%= request.getContextPath() %>/customer/dashboard">Dashboard</a>
        <a href="<%= request.getContextPath() %>/customer/products">Products</a>
        <a href="<%= request.getContextPath() %>/customer/cart">My Cart</a>
        <a href="<%= request.getContextPath() %>/customer/orders">My Orders</a>
        <a href="<%= request.getContextPath() %>/logout">Logout</a>
    </div>
</nav>

<div class="container">

    <div class="heading">
        <h1>My Orders</h1>
        <p>Track your purchases and review products you've bought.</p>
    </div>

    <% if (successMessage != null) { %>
        <div class="success">
            <%= successMessage %>
        </div>
    <% } %>

    <% if (orders == null || orders.isEmpty()) { %>

        <div class="empty">
            <h2>You haven't placed any orders yet.</h2>
            <p>Your purchases will appear here after checkout.</p>

            <a class="button"
               href="<%= request.getContextPath() %>/customer/products">
                Browse Products
            </a>
        </div>

    <% } else { %>

        <% for (Order order : orders) { %>

            <div class="order">

                <div class="order-header">
                    <h3>Order #<%= order.getOrderId() %></h3>

                    <span class="status">
                        <%= order.getOrderStatus() %>
                    </span>
                </div>

                <div class="order-details">

                    <div>
                        <span class="detail-label">Order Date</span>
                        <span class="detail-value">
                            <%= order.getCreatedAt() %>
                        </span>
                    </div>

                    <div>
                        <span class="detail-label">Order Total</span>
                        <span class="detail-value">
                            <%= order.getTotalAmount() %>
                        </span>
                    </div>

                    <div>
                        <span class="detail-label">Shipping Address</span>
                        <span class="detail-value">
                            <%= order.getShippingAddress() %>
                        </span>
                    </div>

                </div>

                <h4 class="products-heading">Purchased Products</h4>

                <%
                    List<OrderItem> orderItems =
                        orderItemsMap != null
                        ? orderItemsMap.get(order.getOrderId())
                        : null;

                    if (orderItems != null) {
                        for (OrderItem item : orderItems) {
                %>

                    <div class="product-item">

                        <span class="product-name">
                            <%= item.getProductName() %>
                        </span>

                        <span class="product-quantity">
                            Quantity: <%= item.getQuantity() %>
                        </span>

                        <a class="review-link"
                           href="<%= request.getContextPath() %>/customer/reviews?productId=<%= item.getProductId() %>">
                            View Reviews / Write a Review →
                        </a>

                    </div>

                <%
                        }
                    }
                %>

            </div>

        <% } %>

    <% } %>

</div>

</body>
</html>
```