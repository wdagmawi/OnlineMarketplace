
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.marketplace.model.User" %>

<%
    List<User> users = (List<User>) request.getAttribute("users");
    String message = request.getParameter("message");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MarketHub | Manage Users</title>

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
            max-width: 1250px;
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
            min-width: 850px;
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

        .role {
            display: inline-block;
            background: #eff6ff;
            color: #1d4ed8;
            padding: 5px 9px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
        }

        .status {
            display: inline-block;
            padding: 5px 9px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
        }

        .active {
            background: #dcfce7;
            color: #166534;
        }

        .blocked {
            background: #fee2e2;
            color: #b91c1c;
        }

        button {
            padding: 8px 13px;
            border: none;
            border-radius: 7px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
        }

        .block {
            background: #fee2e2;
            color: #b91c1c;
        }

        .block:hover {
            background: #fecaca;
        }

        .activate {
            background: #dcfce7;
            color: #166534;
        }

        .activate:hover {
            background: #bbf7d0;
        }

        .admin-label {
            color: #667085;
            font-size: 12px;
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
            Manage Users
        </a>
        <a class="logout"
           href="<%= request.getContextPath() %>/logout">
            Logout
        </a>
    </div>
</nav>

<div class="container">

    <div class="page-header">
        <h1>User Management</h1>
        <p>Monitor registered accounts and manage user access to MarketHub.</p>
    </div>

    <% if (message != null) { %>
        <div class="message"><%= message %></div>
    <% } %>

    <section class="panel">

        <div class="panel-heading">
            <h2>Registered Users</h2>

            <span class="count">
                <%= users == null ? 0 : users.size() %> Users
            </span>
        </div>

        <% if (users == null || users.isEmpty()) { %>

            <div class="empty-state">
                <h3>No Users Found</h3>
                <p>Registered accounts will appear here.</p>
            </div>

        <% } else { %>

            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Role</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>

                    <% for (User user : users) { %>

                        <tr>
                            <td><%= user.getUserId() %></td>

                            <td><%= user.getFullName() %></td>

                            <td><%= user.getEmail() %></td>

                            <td>
                                <%= user.getPhone() == null
                                        ? "-" : user.getPhone() %>
                            </td>

                            <td>
                                <span class="role">
                                    <%= user.getRole() %>
                                </span>
                            </td>

                            <td>
                                <span class="status <%= "ACTIVE".equals(user.getStatus()) ? "active" : "blocked" %>">
                                    <%= user.getStatus() %>
                                </span>
                            </td>

                            <td>
                                <% if (!"ADMIN".equals(user.getRole())) { %>

                                    <form action="<%= request.getContextPath() %>/admin/users"
                                          method="post">

                                        <input type="hidden"
                                               name="userId"
                                               value="<%= user.getUserId() %>">

                                        <% if ("ACTIVE".equals(user.getStatus())) { %>

                                            <input type="hidden"
                                                   name="status"
                                                   value="BLOCKED">

                                            <button class="block" type="submit">
                                                Block
                                            </button>

                                        <% } else { %>

                                            <input type="hidden"
                                                   name="status"
                                                   value="ACTIVE">

                                            <button class="activate" type="submit">
                                                Unblock
                                            </button>

                                        <% } %>

                                    </form>

                                <% } else { %>

                                    <span class="admin-label">
                                        Administrator
                                    </span>

                                <% } %>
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