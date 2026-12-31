
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.marketplace.model.Review" %>

<%
    List<Review> reviews =
        (List<Review>) request.getAttribute("reviews");

    Integer productId =
        (Integer) request.getAttribute("productId");

    Boolean purchased =
        (Boolean) request.getAttribute("purchased");

    Boolean alreadyReviewed =
        (Boolean) request.getAttribute("alreadyReviewed");

    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Reviews - MarketHub</title>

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
            max-width: 900px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .heading {
            margin-bottom: 28px;
        }

        .heading h1 {
            margin: 0 0 8px;
            color: #111c35;
            font-size: 30px;
        }

        .heading p {
            color: #64748b;
            margin: 0;
        }

        .panel {
            background: white;
            padding: 28px;
            border: 1px solid #e9edf4;
            border-radius: 15px;
            margin-bottom: 22px;
            box-shadow: 0 5px 20px rgba(15, 23, 42, 0.04);
        }

        .panel h2 {
            margin: 0 0 22px;
            font-size: 20px;
            color: #111c35;
        }

        label {
            display: block;
            margin: 18px 0 9px;
            font-size: 14px;
            font-weight: 700;
            color: #26344b;
        }

        textarea {
            width: 100%;
            min-height: 125px;
            padding: 14px;
            border: 1px solid #dce2ec;
            border-radius: 10px;
            font-family: inherit;
            font-size: 14px;
            resize: vertical;
            outline: none;
        }

        textarea:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        select {
            width: 100%;
            max-width: 280px;
            padding: 12px;
            border: 1px solid #dce2ec;
            border-radius: 9px;
            background: white;
            font-family: inherit;
            font-size: 14px;
        }

        button {
            margin-top: 20px;
            padding: 13px 22px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 9px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
        }

        button:hover {
            background: #1d4ed8;
        }

        .review {
            padding: 20px 0;
            border-bottom: 1px solid #edf0f5;
        }

        .review:last-child {
            border-bottom: none;
            padding-bottom: 0;
        }

        .customer-name {
            color: #111c35;
            font-weight: 700;
            font-size: 15px;
        }

        .stars {
            color: #f59e0b;
            font-size: 20px;
            letter-spacing: 2px;
            margin-top: 7px;
        }

        .review p {
            color: #475569;
            line-height: 1.6;
            margin: 10px 0;
            white-space: pre-wrap;
        }

        .review-date {
            color: #94a3b8;
            font-size: 12px;
        }

        .message {
            padding: 14px 17px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
        }

        .success {
            background: #dcfce7;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

        .error {
            background: #fee2e2;
            color: #991b1b;
            border: 1px solid #fecaca;
        }

        .notice {
            padding: 16px;
            background: #f0f5ff;
            color: #1e40af;
            border: 1px solid #dce8ff;
            border-radius: 10px;
            line-height: 1.5;
        }

        .back-link {
            display: inline-block;
            margin: 5px 0 30px;
            color: #2563eb;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        .empty {
            color: #64748b;
            text-align: center;
            padding: 25px 10px;
        }

        @media (max-width: 600px) {
            .container {
                margin: 25px auto;
            }

            .panel {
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
        <a href="<%= request.getContextPath() %>/customer/orders">My Orders</a>
        <a href="<%= request.getContextPath() %>/logout">Logout</a>
    </div>
</nav>

<div class="container">

    <div class="heading">
        <h1>Product Reviews</h1>
        <p>Share your experience and see what other customers think.</p>
    </div>

    <% if ("true".equals(success)) { %>
        <div class="message success">
            Your review was submitted successfully!
        </div>
    <% } %>

    <% if ("true".equals(error)) { %>
        <div class="message error">
            Unable to submit review. You must have purchased this product
            and must not have reviewed it already.
        </div>
    <% } %>

    <div class="panel">

        <h2>Write a Review</h2>

        <% if (Boolean.TRUE.equals(purchased)
                && !Boolean.TRUE.equals(alreadyReviewed)) { %>

            <form action="<%= request.getContextPath() %>/customer/reviews"
                  method="post">

                <input type="hidden"
                       name="productId"
                       value="<%= productId %>">

                <label for="rating">Your Rating</label>

                <select name="rating" id="rating" required>
                    <option value="5">5 - Excellent ★★★★★</option>
                    <option value="4">4 - Very Good ★★★★</option>
                    <option value="3">3 - Good ★★★</option>
                    <option value="2">2 - Fair ★★</option>
                    <option value="1">1 - Poor ★</option>
                </select>

                <label for="comment">Your Comment</label>

                <textarea
                    id="comment"
                    name="comment"
                    placeholder="Tell other customers about your experience..."
                    required></textarea>

                <button type="submit">Submit Review</button>

            </form>

        <% } else if (Boolean.TRUE.equals(alreadyReviewed)) { %>

            <div class="notice">
                You have already reviewed this product. Thank you for sharing your feedback!
            </div>

        <% } else { %>

            <div class="notice">
                You must purchase this product before you can submit a review.
            </div>

        <% } %>

    </div>

    <div class="panel">

        <h2>Customer Reviews</h2>

        <% if (reviews == null || reviews.isEmpty()) { %>

            <div class="empty">
                No reviews have been submitted yet.
            </div>

        <% } else { %>

            <% for (Review review : reviews) { %>

                <div class="review">

                    <div class="customer-name">
                        <%= review.getCustomerName() %>
                    </div>

                    <div class="stars">
                        <% for (int i = 0; i < review.getRating(); i++) { %>
                            ★
                        <% } %>
                    </div>

                    <p><%= review.getComment() %></p>

                    <span class="review-date">
                        <%= review.getCreatedAt() %>
                    </span>

                </div>

            <% } %>

        <% } %>

    </div>

    <a class="back-link"
       href="<%= request.getContextPath() %>/customer/products">
        ← Back to Products
    </a>

</div>

</body>
</html>
```