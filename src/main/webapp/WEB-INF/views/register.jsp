
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account | MarketHub</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            background: #f4f6fb;
        }

        .left-panel {
            width: 42%;
            min-height: 100vh;
            padding: 55px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            color: white;
            background: linear-gradient(145deg, #111c35, #1e40af);
        }

        .brand {
            font-size: 27px;
            font-weight: 800;
            letter-spacing: -1px;
        }

        .brand span {
            color: #60a5fa;
        }

        .hero {
            max-width: 450px;
        }

        .hero h1 {
            font-size: 43px;
            line-height: 1.2;
            margin-bottom: 20px;
        }

        .hero p {
            color: #dbeafe;
            font-size: 17px;
            line-height: 1.8;
        }

        .left-footer {
            color: #bfdbfe;
            font-size: 13px;
        }

        .right-panel {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 35px 25px;
        }

        .container {
            width: 100%;
            max-width: 470px;
        }

        .mobile-brand {
            display: none;
            color: #111c35;
            font-size: 25px;
            font-weight: 800;
            margin-bottom: 25px;
        }

        .mobile-brand span {
            color: #2563eb;
        }

        .heading {
            margin-bottom: 27px;
        }

        .heading h2 {
            color: #172033;
            font-size: 30px;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #788398;
            font-size: 15px;
        }

        .error, .success {
            padding: 13px;
            border-radius: 9px;
            margin-bottom: 18px;
            font-size: 14px;
        }

        .error {
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
        }

        .success {
            background: #f0fdf4;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

        .form-group {
            margin-bottom: 17px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #344054;
            font-size: 14px;
            font-weight: 600;
        }

        input, select {
            width: 100%;
            padding: 13px 14px;
            border: 1px solid #dce1eb;
            border-radius: 9px;
            font-size: 14px;
            background: white;
            color: #172033;
            transition: 0.2s;
        }

        input:focus, select:focus {
            outline: none;
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37,99,235,0.12);
        }

        button {
            width: 100%;
            padding: 14px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 9px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.2s;
            margin-top: 5px;
        }

        button:hover {
            background: #1d4ed8;
            transform: translateY(-1px);
        }

        .login {
            text-align: center;
            margin-top: 23px;
            color: #788398;
            font-size: 14px;
        }

        .login a {
            color: #2563eb;
            text-decoration: none;
            font-weight: 700;
        }

        .login a:hover {
            text-decoration: underline;
        }

        @media (max-width: 850px) {
            .left-panel {
                display: none;
            }

            .right-panel {
                min-height: 100vh;
                padding: 25px;
            }

            .mobile-brand {
                display: block;
            }
        }
    </style>
</head>

<body>

    <section class="left-panel">
        <div class="brand">Market<span>Hub</span></div>

        <div class="hero">
            <h1>Join a marketplace built for everyone.</h1>
            <p>
                Create your account, discover amazing products,
                or start selling to customers through MarketHub.
            </p>
        </div>

        <div class="left-footer">
            © 2026 MarketHub. All rights reserved.
        </div>
    </section>

    <main class="right-panel">
        <div class="container">

            <div class="mobile-brand">Market<span>Hub</span></div>

            <div class="heading">
                <h2>Create your account</h2>
                <p class="subtitle">Fill in your details to get started.</p>
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <% if (request.getAttribute("success") != null) { %>
                <div class="success">
                    <%= request.getAttribute("success") %>
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/register"
                  method="post">

                <div class="form-group">
                    <label for="fullName">Full Name</label>
                    <input type="text"
                           id="fullName"
                           name="fullName"
                           placeholder="Enter your full name"
                           required>
                </div>

                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email"
                           id="email"
                           name="email"
                           placeholder="you@example.com"
                           required>
                </div>

                <div class="form-group">
                    <label for="phone">Phone Number</label>
                    <input type="tel"
                           id="phone"
                           name="phone"
                           placeholder="Enter your phone number">
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password"
                           id="password"
                           name="password"
                           placeholder="At least 8 characters"
                           minlength="8"
                           required>
                </div>

                <div class="form-group">
                    <label for="role">Register As</label>
                    <select id="role" name="role" required>
                        <option value="">Select your role</option>
                        <option value="CUSTOMER">Customer</option>
                        <option value="SELLER">Seller</option>
                    </select>
                </div>

                <button type="submit">Create Account</button>

            </form>

            <div class="login">
                Already have an account?
                <a href="${pageContext.request.contextPath}/login">Sign In</a>
            </div>

        </div>
    </main>

</body>
</html>
