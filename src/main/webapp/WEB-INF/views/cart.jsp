
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="com.marketplace.model.CartItem" %>

<%
    List<CartItem> cartItems =
            (List<CartItem>) request.getAttribute("cartItems");

    BigDecimal cartTotal =
            (BigDecimal) request.getAttribute("cartTotal");

    String message = (String) request.getAttribute("message");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Cart | MarketHub</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #f5f7fb;
            color: #172033;
        }

        nav {
            background: #111c35;
            color: white;
            padding: 19px 6%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .brand {
            font-size: 25px;
            font-weight: 800;
            letter-spacing: -1px;
        }

        .brand span {
            color: #60a5fa;
        }

        nav a {
            color: #e2e8f0;
            text-decoration: none;
            margin-left: 22px;
            font-size: 14px;
            font-weight: 600;
        }

        nav a:hover {
            color: #60a5fa;
        }

        .container {
            max-width: 1150px;
            margin: 40px auto;
            padding: 0 25px 50px;
        }

        .page-heading {
            margin-bottom: 28px;
        }

        .page-heading h1 {
            font-size: 30px;
            margin-bottom: 8px;
        }

        .page-heading p {
            color: #788398;
            font-size: 14px;
        }

        .message {
            background: #eff6ff;
            color: #1d4ed8;
            border: 1px solid #bfdbfe;
            padding: 14px 17px;
            border-radius: 9px;
            margin-bottom: 22px;
            font-size: 14px;
        }

        .cart-layout {
            display: grid;
            grid-template-columns: minmax(0, 1fr) 320px;
            gap: 25px;
            align-items: start;
        }

        .cart-list {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .cart-item {
            background: white;
            border: 1px solid #e9edf4;
            border-radius: 13px;
            padding: 23px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
        }

        .details {
            flex: 1;
            min-width: 0;
        }

        .details h3 {
            font-size: 18px;
            margin-bottom: 12px;
        }

        .details p {
            color: #788398;
            font-size: 14px;
            margin-bottom: 8px;
        }

        .details .subtotal {
            color: #2563eb;
            font-weight: 700;
        }

        .quantity-form {
            display: flex;
            flex-direction: column;
            gap: 9px;
            min-width: 110px;
        }

        .quantity-form label {
            font-size: 13px;
            font-weight: 600;
            color: #475569;
        }

        input[type="number"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #dce1eb;
            border-radius: 7px;
            font-size: 14px;
        }

        input[type="number"]:focus {
            outline: none;
            border-color: #2563eb;
        }

        button {
            border: none;
            padding: 10px 14px;
            border-radius: 7px;
            cursor: pointer;
            color: white;
            font-size: 13px;
            font-weight: 700;
            transition: 0.2s;
        }

        .update {
            background: #2563eb;
        }

        .update:hover {
            background: #1d4ed8;
        }

        .remove {
            background: #fee2e2;
            color: #b91c1c;
        }

        .remove:hover {
            background: #fecaca;
        }

        .summary {
            background: white;
            border: 1px solid #e9edf4;
            border-radius: 13px;
            padding: 25px;
            position: sticky;
            top: 20px;
        }

        .summary h2 {
            font-size: 20px;
            margin-bottom: 20px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            color: #788398;
            font-size: 14px;
            padding-bottom: 17px;
            border-bottom: 1px solid #edf0f5;
            margin-bottom: 17px;
        }

        .total-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 22px;
            gap: 10px;
        }

        .total-row span:first-child {
            font-weight: 700;
        }

        .total {
            font-size: 22px;
            color: #2563eb;
            font-weight: 800;
        }

        .checkout {
            display: block;
            text-align: center;
            width: 100%;
            background: #2563eb;
            color: white;
            padding: 14px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 700;
            font-size: 14px;
            margin-bottom: 12px;
            transition: 0.2s;
        }

        .checkout:hover {
            background: #1d4ed8;
        }

        .continue {
            display: block;
            text-align: center;
            width: 100%;
            color: #2563eb;
            background: #eff6ff;
            padding: 13px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
        }

        .continue:hover {
            background: #dbeafe;
        }

        .empty {
            background: white;
            border: 1px solid #e9edf4;
            padding: 65px 25px;
            text-align: center;
            border-radius: 13px;
        }

        .empty h2 {
            font-size: 24px;
            margin-bottom: 12px;
        }

        .empty p {
            color: #788398;
            font-size: 14px;
            margin-bottom: 25px;
        }

        .empty .continue {
            display: inline-block;
            width: auto;
            padding: 13px 22px;
        }

        @media (max-width: 850px) {
            .cart-layout {
                grid-template-columns: 1fr;
            }

            .summary {
                position: static;
            }
        }

        @media (max-width: 600px) {
            nav {
                padding: 18px 20px;
            }

            nav a {
                margin-left: 12px;
            }

            .container {
                margin-top: 25px;
                padding: 0 15px 35px;
            }

            .cart-item {
                flex-direction: column;
                align-items: stretch;
            }

            .quantity-form {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<nav>
    <div class="brand">Market<span>Hub</span></div>

    <div>
        <a href="${pageContext.request.contextPath}/customer/products">
            Products
        </a>

        <a href="${pageContext.request.contextPath}/customer/dashboard">
            Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/logout">
            Logout
        </a>
    </div>
</nav>

<main class="container">

    <div class="page-heading">
        <h1>My Shopping Cart</h1>
        <p>Review your items before proceeding to checkout.</p>
    </div>

    <% if (message != null && !message.isEmpty()) { %>
        <div class="message"><%= message %></div>
    <% } %>

    <% if (cartItems == null || cartItems.isEmpty()) { %>

        <div class="empty">
            <h2>Your cart is empty</h2>
            <p>You haven't added any products yet. Start exploring MarketHub!</p>

            <a class="continue"
               href="${pageContext.request.contextPath}/customer/products">
                Browse Products
            </a>
        </div>

    <% } else { %>

        <div class="cart-layout">

            <section class="cart-list">

                <% for (CartItem item : cartItems) { %>

                    <article class="cart-item">

                        <div class="details">
                            <h3><%= item.getProductName() %></h3>

                            <p>Unit Price: <%= item.getPrice() %></p>

                            <p class="subtotal">
                                Subtotal: <%= item.getSubtotal() %>
                            </p>

                            <p>
                                Available stock: <%= item.getStock() %>
                            </p>
                        </div>

                        <form class="quantity-form"
                              action="${pageContext.request.contextPath}/customer/cart"
                              method="post">

                            <input type="hidden" name="action" value="update">

                            <input type="hidden"
                                   name="cartItemId"
                                   value="<%= item.getCartItemId() %>">

                            <label>Quantity</label>

                            <input type="number"
                                   name="quantity"
                                   min="1"
                                   max="<%= item.getStock() %>"
                                   value="<%= item.getQuantity() %>"
                                   required>

                            <button class="update" type="submit">
                                Update
                            </button>
                        </form>

                        <form action="${pageContext.request.contextPath}/customer/cart"
                              method="post">

                            <input type="hidden" name="action" value="remove">

                            <input type="hidden"
                                   name="cartItemId"
                                   value="<%= item.getCartItemId() %>">

                            <button class="remove" type="submit">
                                Remove
                            </button>
                        </form>

                    </article>

                <% } %>

            </section>

            <aside class="summary">

                <h2>Order Summary</h2>

                <div class="summary-row">
                    <span>Items</span>
                    <span><%= cartItems.size() %></span>
                </div>

                <div class="total-row">
                    <span>Total</span>
                    <span class="total"><%= cartTotal %></span>
                </div>

                <a class="checkout"
                   href="${pageContext.request.contextPath}/customer/checkout">
                    Proceed to Checkout
                </a>

                <a class="continue"
                   href="${pageContext.request.contextPath}/customer/products">
                    Continue Shopping
                </a>

            </aside>

        </div>

    <% } %>

</main>

</body>
</html>
