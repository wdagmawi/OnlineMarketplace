
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.marketplace.model.Product" %>

<%
    List<Product> products =
            (List<Product>) request.getAttribute("products");

    List<String[]> categories =
            (List<String[]>) request.getAttribute("categories");

    String message = request.getParameter("message");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketHub | Seller Products</title>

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
            font-size: 23px;
            font-weight: 800;
            color: white;
            text-decoration: none;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 22px;
            flex-wrap: wrap;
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
            max-width: 1200px;
            margin: 35px auto;
            padding: 0 22px;
        }

        .page-header {
            background: linear-gradient(120deg, #1e3a8a, #2563eb);
            color: white;
            padding: 30px;
            border-radius: 16px;
            margin-bottom: 28px;
        }

        .page-header h1 {
            margin: 0 0 8px;
            font-size: 28px;
        }

        .page-header p {
            margin: 0;
            color: #dbeafe;
        }

        .content-grid {
            display: grid;
            grid-template-columns: 0.85fr 1.5fr;
            gap: 24px;
            align-items: start;
        }

        .panel {
            background: white;
            padding: 25px;
            border-radius: 15px;
            border: 1px solid #e9edf4;
            box-shadow: 0 4px 15px rgba(20, 35, 65, 0.04);
        }

        .panel h2 {
            font-size: 20px;
            margin: 0 0 22px;
            color: #172033;
        }

        label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin: 15px 0 7px;
            color: #344054;
        }

        input, textarea, select {
            width: 100%;
            padding: 12px;
            border: 1px solid #dce2eb;
            border-radius: 8px;
            font: inherit;
            font-size: 14px;
            background: white;
        }

        input:focus, textarea:focus, select:focus {
            outline: none;
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.10);
        }

        textarea {
            resize: vertical;
        }

        button {
            border: none;
            border-radius: 8px;
            padding: 11px 17px;
            font-weight: 600;
            cursor: pointer;
            font-size: 14px;
        }

        .add-btn {
            width: 100%;
            margin-top: 20px;
            background: #2563eb;
            color: white;
        }

        .add-btn:hover {
            background: #1d4ed8;
        }

        .delete-btn {
            background: #fee2e2;
            color: #b91c1c;
            padding: 8px 12px;
        }

        .delete-btn:hover {
            background: #fecaca;
        }

        .notice {
            padding: 13px 16px;
            border-radius: 9px;
            margin-bottom: 18px;
            font-size: 14px;
        }

        .success {
            color: #166534;
            background: #dcfce7;
        }

        .error {
            color: #991b1b;
            background: #fee2e2;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 570px;
        }

        th, td {
            padding: 14px 12px;
            text-align: left;
            border-bottom: 1px solid #edf0f5;
            font-size: 13px;
        }

        th {
            color: #667085;
            background: #f8fafc;
            font-weight: 700;
        }

        td {
            color: #344054;
        }

        .status {
            display: inline-block;
            padding: 5px 9px;
            border-radius: 20px;
            background: #dcfce7;
            color: #166534;
            font-size: 12px;
            font-weight: 600;
        }

        .empty-state {
            text-align: center;
            padding: 35px 15px;
            color: #667085;
        }

        .back-link {
            display: inline-block;
            margin-top: 25px;
            color: #2563eb;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        @media (max-width: 850px) {
            .content-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 600px) {
            .navbar {
                padding: 16px 20px;
            }

            .nav-links {
                gap: 13px;
            }

            .container {
                margin-top: 22px;
                padding: 0 14px;
            }

            .page-header {
                padding: 23px;
            }

            .page-header h1 {
                font-size: 23px;
            }

            .panel {
                padding: 19px;
            }
        }
    </style>
</head>

<body>

<nav class="navbar">
    <a class="brand" href="<%= request.getContextPath() %>/seller/dashboard">
        MarketHub
    </a>

    <div class="nav-links">
        <a href="<%= request.getContextPath() %>/seller/dashboard">Dashboard</a>
        <a href="<%= request.getContextPath() %>/seller/products">My Products</a>
        <a class="logout" href="<%= request.getContextPath() %>/logout">Logout</a>
    </div>
</nav>

<div class="container">

    <div class="page-header">
        <h1>Product Management</h1>
        <p>Add new products, monitor your inventory, and manage your listings.</p>
    </div>

    <% if ("added".equals(message)) { %>
        <div class="notice success">Product added successfully.</div>
    <% } else if ("deleted".equals(message)) { %>
        <div class="notice success">Product deleted successfully.</div>
    <% } else if ("failed".equals(message)) { %>
        <div class="notice error">Operation failed. Please try again.</div>
    <% } %>

    <% if ("invalid".equals(error)) { %>
        <div class="notice error">
            Invalid product details. Please check your input.
        </div>
    <% } %>

    <div class="content-grid">

        <section class="panel">
            <h2>Add New Product</h2>

            <form action="<%= request.getContextPath() %>/seller/products"
                  method="post">

                <input type="hidden" name="action" value="add">

                <label>Product Name</label>
                <input type="text" name="productName"
                       required maxlength="150"
                       placeholder="Enter product name">

                <label>Description</label>
                <textarea name="description" rows="4"
                          placeholder="Describe your product"></textarea>

                <label>Category</label>
                <select name="categoryId" required>
                    <option value="">Select Category</option>

                    <% if (categories != null) {
                        for (String[] category : categories) { %>
                            <option value="<%= category[0] %>">
                                <%= category[1] %>
                            </option>
                    <%  }
                       } %>
                </select>

                <label>Price</label>
                <input type="number" name="price"
                       min="0.01" step="0.01"
                       required placeholder="0.00">

                <label>Stock Quantity</label>
                <input type="number" name="stock"
                       min="0" required placeholder="Available quantity">

                <label>Product Image URL</label>
                <input type="url" name="imageUrl"
                       placeholder="https://example.com/image.jpg">

                <button type="submit" class="add-btn">
                    + Add Product
                </button>
            </form>
        </section>

        <section class="panel">
            <h2>My Products</h2>

            <% if (products == null || products.isEmpty()) { %>

                <div class="empty-state">
                    <h3>No Products Yet</h3>
                    <p>Your listed products will appear here.</p>
                </div>

            <% } else { %>

                <div class="table-wrapper">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Product</th>
                                <th>Price</th>
                                <th>Stock</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>

                        <tbody>
                        <% for (Product product : products) { %>
                            <tr>
                                <td><%= product.getProductId() %></td>
                                <td><%= product.getProductName() %></td>
                                <td><%= product.getPrice() %></td>
                                <td><%= product.getStock() %></td>
                                <td>
                                    <span class="status">
                                        <%= product.getStatus() %>
                                    </span>
                                </td>
                                <td>
                                    <form action="<%= request.getContextPath() %>/seller/products"
                                          method="post"
                                          onsubmit="return confirm('Delete this product?');">

                                        <input type="hidden" name="action"
                                               value="delete">

                                        <input type="hidden" name="productId"
                                               value="<%= product.getProductId() %>">

                                        <button type="submit" class="delete-btn">
                                            Delete
                                        </button>
                                    </form>
                                </td>
                            </tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>

            <% } %>
        </section>

    </div>

    <a class="back-link"
       href="<%= request.getContextPath() %>/seller/dashboard">
        ← Back to Dashboard
    </a>

</div>

</body>
</html>
```