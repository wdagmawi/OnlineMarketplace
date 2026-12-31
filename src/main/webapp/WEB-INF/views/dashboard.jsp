
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String currentRole = String.valueOf(session.getAttribute("role")).trim().toUpperCase();
    String fullName = String.valueOf(session.getAttribute("fullName"));
    String firstName = fullName.contains(" ") ? fullName.substring(0, fullName.indexOf(" ")) : fullName;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | MarketHub</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: #f5f7fb;
            color: #172033;
        }

        .layout {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */
        .sidebar {
            width: 250px;
            background: #111c35;
            color: white;
            padding: 30px 20px;
            display: flex;
            flex-direction: column;
            flex-shrink: 0;
        }

        .brand {
            font-size: 24px;
            font-weight: 800;
            margin-bottom: 50px;
            letter-spacing: -1px;
        }

        .brand span {
            color: #60a5fa;
        }

        .menu-label {
            color: #8793aa;
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            margin: 0 0 15px 10px;
        }

        .nav-link {
            display: block;
            color: #c5cee0;
            text-decoration: none;
            padding: 13px 14px;
            border-radius: 9px;
            margin-bottom: 8px;
            font-size: 14px;
            transition: 0.2s;
        }

        .nav-link:hover,
        .nav-link.active {
            background: #25385e;
            color: white;
        }

        .sidebar-bottom {
            margin-top: auto;
        }

        .logout {
            display: block;
            background: #25385e;
            color: #fca5a5;
            text-decoration: none;
            padding: 13px 14px;
            border-radius: 9px;
            font-size: 14px;
        }

        .logout:hover {
            background: #3b2940;
        }

        /* Main content */
        .main {
            flex: 1;
            min-width: 0;
            padding: 35px 45px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            margin-bottom: 40px;
        }

        .topbar h2 {
            font-size: 23px;
            font-weight: 700;
        }

        .topbar p {
            color: #8791a3;
            font-size: 13px;
            margin-top: 5px;
        }

        .profile {
            display: flex;
            align-items: center;
            gap: 12px;
            background: white;
            padding: 10px 16px;
            border: 1px solid #e8edf5;
            border-radius: 12px;
        }

        .avatar {
            width: 38px;
            height: 38px;
            background: #dbeafe;
            color: #2563eb;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-weight: 700;
        }

        .profile strong {
            display: block;
            font-size: 13px;
        }

        .profile small {
            color: #8791a3;
            font-size: 11px;
        }

        /* Welcome section */
        .welcome {
            background: linear-gradient(120deg, #1d4ed8, #2563eb, #3b82f6);
            color: white;
            padding: 35px;
            border-radius: 18px;
            margin-bottom: 35px;
            box-shadow: 0 10px 25px rgba(37, 99, 235, 0.12);
        }

        .welcome h1 {
            font-size: 28px;
            margin-bottom: 10px;
        }

        .welcome p {
            color: #dbeafe;
            font-size: 14px;
            line-height: 1.7;
        }

        .section-heading {
            margin-bottom: 18px;
        }

        .section-heading h3 {
            font-size: 18px;
            margin-bottom: 5px;
        }

        .section-heading p {
            color: #8791a3;
            font-size: 13px;
        }

        /* Action cards */
        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
        }

        .card {
            background: white;
            border: 1px solid #e9edf4;
            border-radius: 15px;
            padding: 25px;
            transition: 0.25s;
        }

        .card:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 28px rgba(20, 40, 80, 0.08);
            border-color: #bfdbfe;
        }

        .card-icon {
            width: 48px;
            height: 48px;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #eff6ff;
            border-radius: 12px;
            font-size: 22px;
            margin-bottom: 20px;
        }

        .card h4 {
            font-size: 16px;
            margin-bottom: 9px;
        }

        .card p {
            color: #8791a3;
            font-size: 13px;
            line-height: 1.6;
            min-height: 42px;
            margin-bottom: 20px;
        }

        .card a {
            display: inline-block;
            color: #2563eb;
            text-decoration: none;
            font-size: 13px;
            font-weight: 700;
        }

        .card a:hover {
            color: #1d4ed8;
        }

        .footer {
            margin-top: 50px;
            border-top: 1px solid #e8edf5;
            padding-top: 20px;
            color: #9aa3b2;
            font-size: 12px;
        }

        @media (max-width: 750px) {
            .layout {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                padding: 20px;
            }

            .brand {
                margin-bottom: 20px;
            }

            .sidebar-bottom {
                margin-top: 20px;
            }

            .main {
                padding: 25px 18px;
            }

            .topbar {
                align-items: flex-start;
                flex-direction: column;
            }

            .welcome {
                padding: 25px;
            }

            .welcome h1 {
                font-size: 23px;
            }
        }
    </style>
</head>

<body>

<div class="layout">

    <aside class="sidebar">

        <div class="brand">Market<span>Hub.</span></div>

        <div class="menu-label">Workspace</div>

        <a class="nav-link active"
           href="<%= request.getContextPath() %>/<%= currentRole.toLowerCase() %>/dashboard">
            ◈ Dashboard
        </a>

        <% if ("ADMIN".equals(currentRole)) { %>

            <a class="nav-link" href="<%= request.getContextPath() %>/admin/users">
                ♙ Manage Users
            </a>

            <a class="nav-link" href="<%= request.getContextPath() %>/admin/products">
                ▦ Manage Products
            </a>

            <a class="nav-link" href="<%= request.getContextPath() %>/admin/orders">
                ◷ Manage Orders
            </a>

        <% } else if ("SELLER".equals(currentRole)) { %>

            <a class="nav-link" href="<%= request.getContextPath() %>/seller/products">
                ▦ My Products
            </a>

        <% } else if ("CUSTOMER".equals(currentRole)) { %>

            <a class="nav-link" href="<%= request.getContextPath() %>/customer/products">
                ◫ Browse Products
            </a>

            <a class="nav-link" href="<%= request.getContextPath() %>/customer/cart">
                🛒 My Cart
            </a>

            <a class="nav-link" href="<%= request.getContextPath() %>/customer/orders">
                ◷ My Orders
            </a>

        <% } %>

        <div class="sidebar-bottom">
            <a class="logout" href="<%= request.getContextPath() %>/logout">
                ↪ Sign Out
            </a>
        </div>

    </aside>

    <main class="main">

        <header class="topbar">
            <div>
                <h2>Dashboard</h2>
                <p>Manage your marketplace activity.</p>
            </div>

            <div class="profile">
                <div class="avatar">
                    <%= firstName.substring(0, 1).toUpperCase() %>
                </div>
                <div>
                    <strong><%= firstName %></strong>
                    <small><%= currentRole %></small>
                </div>
            </div>
        </header>

        <section class="welcome">
            <h1>Welcome back, <%= firstName %> 👋</h1>
            <p>
                <% if ("ADMIN".equals(currentRole)) { %>
                    Manage users, monitor products, and oversee marketplace orders.
                <% } else if ("SELLER".equals(currentRole)) { %>
                    Manage your products and keep your store up to date.
                <% } else { %>
                    Discover products, manage your shopping cart, and track your orders.
                <% } %>
            </p>
        </section>

        <section>
            <div class="section-heading">
                <h3>Quick Actions</h3>
                <p>Choose what you would like to do today.</p>
            </div>

            <div class="cards">

                <% if ("ADMIN".equals(currentRole)) { %>

                    <div class="card">
                        <div class="card-icon">♙</div>
                        <h4>User Management</h4>
                        <p>View marketplace accounts and manage user access.</p>
                        <a href="<%= request.getContextPath() %>/admin/users">Manage Users →</a>
                    </div>

                    <div class="card">
                        <div class="card-icon">▦</div>
                        <h4>Product Management</h4>
                        <p>Review listed products and manage the marketplace catalogue.</p>
                        <a href="<%= request.getContextPath() %>/admin/products">Manage Products →</a>
                    </div>

                    <div class="card">
                        <div class="card-icon">◷</div>
                        <h4>Order Management</h4>
                        <p>Review customer orders and update their order statuses.</p>
                        <a href="<%= request.getContextPath() %>/admin/orders">Manage Orders →</a>
                    </div>

                <% } else if ("SELLER".equals(currentRole)) { %>

                    <div class="card">
                        <div class="card-icon">▦</div>
                        <h4>My Products</h4>
                        <p>Add new products, update listings, and manage your inventory.</p>
                        <a href="<%= request.getContextPath() %>/seller/products">Manage Products →</a>
                    </div>

                <% } else if ("CUSTOMER".equals(currentRole)) { %>

                    <div class="card">
                        <div class="card-icon">◫</div>
                        <h4>Explore Products</h4>
                        <p>Browse the marketplace and discover products you might like.</p>
                        <a href="<%= request.getContextPath() %>/customer/products">Browse Products →</a>
                    </div>

                    <div class="card">
                        <div class="card-icon">🛒</div>
                        <h4>Shopping Cart</h4>
                        <p>Review your selected products and continue to checkout.</p>
                        <a href="<%= request.getContextPath() %>/customer/cart">Open Cart →</a>
                    </div>

                    <div class="card">
                        <div class="card-icon">◷</div>
                        <h4>My Orders</h4>
                        <p>Track your purchases and manage your product reviews.</p>
                        <a href="<%= request.getContextPath() %>/customer/orders">View Orders →</a>
                    </div>

                <% } %>

            </div>
        </section>

        <div class="footer">
            © 2026 MarketHub. All rights reserved.
        </div>

    </main>

</div>

</body>
</html>
