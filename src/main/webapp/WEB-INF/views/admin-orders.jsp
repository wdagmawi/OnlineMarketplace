
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.marketplace.model.Order" %>

<%
    List<Order> orders =
        (List<Order>) request.getAttribute("orders");

    String message = request.getParameter("message");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketHub | Manage Orders</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f5f7fb;
            color: #172033;
        }

        .navbar {
            background: #111c35;
            color: white;
            padding: 17px 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .brand {
            color: white;
            text-decoration: none;
            font-size: 23px;
            font-weight: 800;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 22px;
        }

        .nav-links a {
            color: #dce5f5;
            text-decoration: none;
            font-size: 14px;
        }

        .nav-links a:hover {
            color: white;
        }

        .logout {
            background: #dc2626;
            padding: 9px 15px;
            border-radius: 7px;
        }

        .container {
            max-width: 1350px;
            margin: 35px auto;
            padding: 0 22px;
        }

        .page-header {
            background: linear-gradient(120deg, #1e3a8a, #2563eb);
            color: white;
            padding: 30px;
            border-radius: 16px;
            margin-bottom: 25px;
        }

        .page-header h1 {
            margin: 0 0 8px;
            font-size: 28px;
        }

        .page-header p {
            margin: 0;
            color: #dbeafe;
        }

        .panel {
            background: white;
            padding: 25px;
            border-radius: 15px;
            border: 1px solid #e9edf4;
            box-shadow: 0 4px 15px rgba(20, 35, 65, 0.04);
        }

        .panel-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            margin-bottom: 20px;
        }

        .panel-heading h2 {
            margin: 0;
            font-size: 20px;
        }

        .count {
            background: #eff6ff;
            color: #1d4ed8;
            padding: 7px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
        }

        .message {
            background: #dcfce7;
            color: #166534;
            padding: 13px 16px;
            border-radius: 9px;
            margin-bottom: 18px;
            font-size: 14px;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1050px;
        }

        th, td {
            padding: 15px 12px;
            border-bottom: 1px solid #edf0f5;
            text-align: left;
            font-size: 13px;
        }

        th {
            background: #f8fafc;
            color: #667085;
            font-weight: 700;
        }

        td {
            color: #344054;
        }

        .status {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            background: #eff6ff;
            color: #1d4ed8;
        }

        .status-pending {
            background: #fef3c7;
            color: #92400e;
        }

        .status-confirmed {
            background: #dbeafe;
            color: #1e40af;
        }

        .status-shipped {
            background: #ede9fe;
            color: #6d28d9;
        }

        .status-delivered {
            background: #dcfce7;
            color: #166534;
        }

        .status-cancelled {
            background: #fee2e2;
            color: #b91c1c;
        }

        .update-form {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        select {
            padding: 9px;
            border: 1px solid #dce2eb;
            border-radius: 7px;
            background: white;
            font-size: 12px;
        }

        button {
            background: #2563eb;
            color: white;
            border: none;
            padding: 9px 13px;
            cursor: pointer;
            border-radius: 7px;
            font-size: 12px;
            font-weight: 600;
        }

        button:hover {
            background: #1d4ed8;
        }

        .empty-state {
            text-align: center;
            padding: 35px;
            color: #667085;
        }

        .back-link {
            display: inline-block;
            margin-top: 23px;
            color: #2563eb;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        @media (max-width: 600px) {
            .navbar {
                padding: 16px 20px;
            }

            .nav-links {
                gap: 13px;
            }

            .container {
                padding: 0 14px;
                margin-top: 22px;
            }

            .page-header {
                padding: 23px;
            }

            .page-header h1 {
                font-size: 23px;
            }

            .panel {
                padding: 17px;
            }
        }
    </style>
</head>

<body>

<nav class="navbar">
    <a class="brand"
       href="<%= request.getContextPath() %>/admin/dashboard">
        MarketHub
    </a>

    <div class="nav-links">
        <a href="<%= request.getContextPath() %>/admin/dashboard">
            Dashboard
        </a>
        <a href="<%= request.getContextPath() %>/admin/users">
            Users
        </a>
        <a href="<%= request.getContextPath() %>/admin/products">
            Products
        </a>
        <a href="<%= request.getContextPath() %>/admin/orders">
            Orders
        </a>
        <a class="logout"
           href="<%= request.getContextPath() %>/logout">
            Logout
        </a>
    </div>
</nav>

<div class="container">

    <div class="page-header">
        <h1>Order Management</h1>
        <p>Monitor customer orders and manage their fulfillment status.</p>
    </div>

    <% if (message != null) { %>
        <div class="message"><%= message %></div>
    <% } %>

    <section class="panel">

        <div class="panel-heading">
            <h2>All Orders</h2>

            <span class="count">
                <%= orders == null ? 0 : orders.size() %> Orders
            </span>
        </div>

        <% if (orders == null || orders.isEmpty()) { %>

            <div class="empty-state">
                <h3>No Orders Found</h3>
                <p>Customer orders will appear here.</p>
            </div>

        <% } else { %>

            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Customer ID</th>
                            <th>Total</th>
                            <th>Shipping Address</th>
                            <th>Date</th>
                            <th>Status</th>
                            <th>Update Status</th>
                        </tr>
                    </thead>

                    <tbody>

                    <% for (Order order : orders) { %>

                        <tr>
                            <td><%= order.getOrderId() %></td>

                            <td><%= order.getCustomerId() %></td>

                            <td><%= order.getTotalAmount() %></td>

                            <td><%= order.getShippingAddress() %></td>

                            <td><%= order.getCreatedAt() %></td>

                            <td>
                                <span class="status status-<%= order.getOrderStatus().toLowerCase() %>">
                                    <%= order.getOrderStatus() %>
                                </span>
                            </td>

                            <td>
                                <form class="update-form"
                                      method="post"
                                      action="<%= request.getContextPath() %>/admin/orders">

                                    <input type="hidden"
                                           name="orderId"
                                           value="<%= order.getOrderId() %>">

                                    <select name="status">
                                        <option value="PENDING"
                                            <%= "PENDING".equals(order.getOrderStatus()) ? "selected" : "" %>>
                                            PENDING
                                        </option>

                                        <option value="CONFIRMED"
                                            <%= "CONFIRMED".equals(order.getOrderStatus()) ? "selected" : "" %>>
                                            CONFIRMED
                                        </option>

                                        <option value="SHIPPED"
                                            <%= "SHIPPED".equals(order.getOrderStatus()) ? "selected" : "" %>>
                                            SHIPPED
                                        </option>

                                        <option value="DELIVERED"
                                            <%= "DELIVERED".equals(order.getOrderStatus()) ? "selected" : "" %>>
                                            DELIVERED
                                        </option>

                                        <option value="CANCELLED"
                                            <%= "CANCELLED".equals(order.getOrderStatus()) ? "selected" : "" %>>
                                            CANCELLED
                                        </option>
                                    </select>

                                    <button type="submit">Update</button>
                                </form>
                            </td>
                        </tr>

                    <% } %>

                    </tbody>
                </table>
            </div>

        <% } %>

    </section>

    <a class="back-link"
       href="<%= request.getContextPath() %>/admin/dashboard">
        ← Back to Dashboard
    </a>

</div>

</body>
</html>
```