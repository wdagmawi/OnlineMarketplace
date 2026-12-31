
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.marketplace.model.Product" %>

<%
    List<Product> products =
            (List<Product>) request.getAttribute("products");

    List<String[]> categories =
            (List<String[]>) request.getAttribute("categories");

    String keyword = (String) request.getAttribute("keyword");
    Integer selectedCategory =
            (Integer) request.getAttribute("selectedCategory");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shop Products | MarketHub</title>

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

        .navbar {
            background: #111c35;
            color: white;
            padding: 19px 6%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        .brand {
            font-size: 25px;
            font-weight: 800;
            letter-spacing: -1px;
        }

        .brand span {
            color: #60a5fa;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 25px;
            flex-wrap: wrap;
        }

        .nav-links a {
            color: #e2e8f0;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: 0.2s;
        }

        .nav-links a:hover {
            color: #60a5fa;
        }

        .page-container {
            max-width: 1250px;
            margin: 35px auto;
            padding: 0 25px 50px;
        }

        .welcome {
            background: linear-gradient(120deg, #1e3a8a, #2563eb);
            color: white;
            padding: 38px;
            border-radius: 16px;
            margin-bottom: 30px;
        }

        .welcome h1 {
            font-size: 30px;
            margin-bottom: 10px;
        }

        .welcome p {
            color: #dbeafe;
            font-size: 15px;
        }

        .section-heading {
            margin-bottom: 20px;
        }

        .section-heading h2 {
            font-size: 23px;
            margin-bottom: 6px;
        }

        .section-heading p {
            color: #788398;
            font-size: 14px;
        }

        .search-box {
            background: white;
            padding: 22px;
            border-radius: 13px;
            border: 1px solid #e9edf4;
            margin-bottom: 30px;
        }

        .search-form {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .search-form input,
        .search-form select {
            flex: 1;
            min-width: 180px;
            padding: 13px 15px;
            border: 1px solid #dce1eb;
            border-radius: 8px;
            font-size: 14px;
            background: white;
            color: #172033;
        }

        .search-form input:focus,
        .search-form select:focus {
            outline: none;
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37,99,235,0.1);
        }

        button {
            border: none;
            background: #2563eb;
            color: white;
            padding: 13px 22px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.2s;
        }

        button:hover {
            background: #1d4ed8;
            transform: translateY(-1px);
        }

        .products {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(245px, 1fr));
            gap: 22px;
        }

        .product-card {
            background: white;
            border: 1px solid #e9edf4;
            border-radius: 13px;
            padding: 16px;
            transition: 0.25s;
            display: flex;
            flex-direction: column;
            min-width: 0;
        }

        .product-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 25px rgba(15,23,42,0.08);
        }

        .image-container {
            height: 190px;
            background: #f5f7fb;
            border-radius: 9px;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            margin-bottom: 17px;
        }

        .image-container img {
            width: 100%;
            height: 100%;
            object-fit: contain;
        }

        .image-placeholder {
            color: #94a3b8;
            font-size: 14px;
        }

        .product-card h3 {
            font-size: 17px;
            margin-bottom: 9px;
            color: #172033;
        }

        .description {
            font-size: 13px;
            color: #788398;
            line-height: 1.6;
            margin-bottom: 13px;
            flex-grow: 1;
        }

        .price {
            font-size: 21px;
            color: #2563eb;
            font-weight: 800;
            margin-bottom: 10px;
        }

        .stock {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 15px;
        }

        .review-link {
            display: inline-block;
            font-size: 13px;
            color: #2563eb;
            text-decoration: none;
            font-weight: 600;
            margin-bottom: 15px;
        }

        .review-link:hover {
            text-decoration: underline;
        }

        .cart-form {
            margin-top: auto;
        }

        .cart-form button {
            width: 100%;
        }

        .empty {
            grid-column: 1 / -1;
            background: white;
            padding: 55px 25px;
            text-align: center;
            border-radius: 13px;
            border: 1px solid #e9edf4;
        }

        .empty h3 {
            font-size: 21px;
            margin-bottom: 10px;
        }

        .empty p {
            color: #788398;
            font-size: 14px;
        }

        .footer {
            text-align: center;
            padding: 25px;
            color: #94a3b8;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            .navbar {
                padding: 18px 20px;
            }

            .nav-links {
                gap: 15px;
            }

            .page-container {
                margin-top: 22px;
                padding: 0 15px 35px;
            }

            .welcome {
                padding: 25px;
            }

            .welcome h1 {
                font-size: 24px;
            }

            .search-form {
                flex-direction: column;
            }

            .search-form input,
            .search-form select,
            .search-form button {
                width: 100%;
            }

            .products {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

<nav class="navbar">
    <div class="brand">Market<span>Hub</span></div>

    <div class="nav-links">
        <a href="<%= request.getContextPath() %>/customer/dashboard">
            Dashboard
        </a>

        <a href="<%= request.getContextPath() %>/customer/cart">
            My Cart
        </a>

        <a href="<%= request.getContextPath() %>/customer/orders">
            My Orders
        </a>

        <a href="<%= request.getContextPath() %>/logout">
            Logout
        </a>
    </div>
</nav>

<main class="page-container">

    <section class="welcome">
        <h1>Discover Your Next Favorite Product</h1>
        <p>Explore our collection and find exactly what you're looking for.</p>
    </section>

    <section class="section-heading">
        <h2>Explore Products</h2>
        <p>Browse our products or search by name and category.</p>
    </section>

    <section class="search-box">

        <form class="search-form"
              action="<%= request.getContextPath() %>/customer/products"
              method="get">

            <input type="text"
                   name="keyword"
                   placeholder="Search products..."
                   value="<%= keyword == null ? "" : keyword %>">

            <select name="categoryId">
                <option value="0">All Categories</option>

                <% if (categories != null) {
                    for (String[] category : categories) {
                        boolean selected = selectedCategory != null
                                && selectedCategory == Integer.parseInt(category[0]);
                %>

                    <option value="<%= category[0] %>"
                            <%= selected ? "selected" : "" %>>
                        <%= category[1] %>
                    </option>

                <%  }
                   } %>
            </select>

            <button type="submit">Search Products</button>

        </form>

    </section>

    <section class="products">

        <% if (products == null || products.isEmpty()) { %>

            <div class="empty">
                <h3>No products found</h3>
                <p>Try another search term or select a different category.</p>
            </div>

        <% } else {
            for (Product product : products) {
        %>

            <article class="product-card">

                <div class="image-container">

                    <% if (product.getImageUrl() != null
                            && !product.getImageUrl().trim().isEmpty()) { %>

                        <img src="<%= product.getImageUrl() %>"
                             alt="<%= product.getProductName() %>">

                    <% } else { %>

                        <div class="image-placeholder">
                            No image available
                        </div>

                    <% } %>

                </div>

                <h3><%= product.getProductName() %></h3>

                <p class="description">
                    <%= product.getDescription() == null
                            ? "" : product.getDescription() %>
                </p>

                <p class="price">
                    <%= product.getPrice() %>
                </p>

                <p class="stock">
                    Available stock: <%= product.getStock() %>
                </p>

                <a class="review-link"
                   href="<%= request.getContextPath() %>/customer/reviews?productId=<%= product.getProductId() %>">
                    View Reviews / Write a Review
                </a>

                <form class="cart-form"
                      action="<%= request.getContextPath() %>/customer/cart"
                      method="post">

                    <input type="hidden" name="action" value="add">

                    <input type="hidden"
                           name="productId"
                           value="<%= product.getProductId() %>">

                    <input type="hidden" name="quantity" value="1">

                    <button type="submit">Add to Cart</button>

                </form>

            </article>

        <%  }
           } %>

    </section>

</main>

<footer class="footer">
    © 2026 MarketHub. All rights reserved.
</footer>

</body>
</html>
