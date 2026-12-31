
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.marketplace.model.CartItem" %>

<%
    List<CartItem> items =
        (List<CartItem>) request.getAttribute("cartItems");

    Object total = request.getAttribute("total");
    String errorMessage =
        (String) request.getAttribute("errorMessage");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - MarketHub</title>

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
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .page-heading {
            margin-bottom: 28px;
        }

        .page-heading h1 {
            margin: 0 0 8px;
            font-size: 30px;
            color: #111c35;
        }

        .page-heading p {
            color: #64748b;
            margin: 0;
        }

        .checkout-layout {
            display: grid;
            grid-template-columns: 1.4fr 1fr;
            gap: 25px;
            align-items: start;
        }

        .card {
            background: white;
            border: 1px solid #e9edf4;
            border-radius: 16px;
            padding: 26px;
            box-shadow: 0 5px 20px rgba(15, 23, 42, 0.04);
        }

        .card h2 {
            margin: 0 0 22px;
            font-size: 19px;
            color: #111c35;
        }

        .item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            padding: 16px 0;
            border-bottom: 1px solid #edf0f5;
        }

        .item-name {
            font-weight: 600;
            color: #26344b;
        }

        .item-quantity {
            display: block;
            color: #8490a3;
            font-size: 13px;
            margin-top: 5px;
        }

        .item-price {
            font-weight: 700;
            white-space: nowrap;
            color: #111c35;
        }

        .total-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 22px;
            font-size: 20px;
            font-weight: 800;
            color: #111c35;
        }

        label {
            display: block;
            margin: 20px 0 9px;
            font-size: 14px;
            font-weight: 700;
            color: #26344b;
        }

        textarea {
            width: 100%;
            min-height: 125px;
            resize: vertical;
            padding: 14px;
            border: 1px solid #dce2ec;
            border-radius: 10px;
            font-family: inherit;
            font-size: 14px;
            outline: none;
        }

        textarea:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .payment-box {
            margin-top: 22px;
            padding: 16px;
            background: #f0f5ff;
            border: 1px solid #dce8ff;
            border-radius: 10px;
        }

        .payment-box strong {
            color: #1d4ed8;
        }

        .payment-box p {
            margin: 6px 0 0;
            font-size: 13px;
            color: #64748b;
        }

        .place-order {
            width: 100%;
            margin-top: 24px;
            padding: 15px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }

        .place-order:hover {
            background: #1d4ed8;
        }

        .back-link {
            display: inline-block;
            margin-top: 22px;
            color: #2563eb;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        .error {
            padding: 13px 16px;
            margin-bottom: 22px;
            background: #fff1f2;
            color: #be123c;
            border: 1px solid #fecdd3;
            border-radius: 9px;
        }

        .secure-note {
            margin-top: 18px;
            text-align: center;
            color: #8490a3;
            font-size: 12px;
        }

        @media (max-width: 750px) {
            .checkout-layout {
                grid-template-columns: 1fr;
            }

            .container {
                margin: 25px auto;
            }

            .card {
                padding: 20px;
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
        <a href="<%= request.getContextPath() %>/customer/cart">Cart</a>
        <a href="<%= request.getContextPath() %>/customer/orders">My Orders</a>
        <a href="<%= request.getContextPath() %>/logout">Logout</a>
    </div>
</nav>

<div class="container">

    <div class="page-heading">
        <h1>Checkout</h1>
        <p>Review your order and enter your delivery information.</p>
    </div>

    <% if (errorMessage != null) { %>
        <div class="error"><%= errorMessage %></div>
    <% } %>

    <div class="checkout-layout">

        <div class="card">
            <h2>Order Summary</h2>

            <% if (items != null) {
                for (CartItem item : items) { %>

                <div class="item">
                    <div>
                        <div class="item-name">
                            <%= item.getProductName() %>
                        </div>

                        <span class="item-quantity">
                            Quantity: <%= item.getQuantity() %>
                        </span>
                    </div>

                    <div class="item-price">
                        <%= item.getSubtotal() %>
                    </div>
                </div>

            <%  }
               } %>

            <div class="total-row">
                <span>Total</span>
                <span><%= total %></span>
            </div>

            <a class="back-link"
               href="<%= request.getContextPath() %>/customer/cart">
                ← Back to Cart
            </a>
        </div>

        <div class="card">
            <h2>Delivery Information</h2>

            <form action="<%= request.getContextPath() %>/customer/checkout"
                  method="post">

                <label for="shippingAddress">
                    Complete Shipping Address
                </label>

                <textarea
                    id="shippingAddress"
                    name="shippingAddress"
                    placeholder="Enter your city, area, street and other delivery details"
                    required></textarea>

                <div class="payment-box">
                    <strong>Cash on Delivery</strong>
                    <p>Pay for your order when it arrives.</p>
                </div>

                <button type="submit" class="place-order">
                    Place Order
                </button>

            </form>

            <div class="secure-note">
                Please verify your delivery address before placing your order.
            </div>
        </div>

    </div>
</div>

</body>
</html>
```