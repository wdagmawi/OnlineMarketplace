
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | MarketHub</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            background: #f4f6fb;
        }

        .left-panel {
            width: 50%;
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
            max-width: 490px;
        }

        .hero h1 {
            font-size: 46px;
            line-height: 1.2;
            margin-bottom: 20px;
        }

        .hero p {
            font-size: 17px;
            line-height: 1.8;
            color: #dbeafe;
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
            padding: 35px;
        }

        .login-container {
            width: 100%;
            max-width: 420px;
        }

        .mobile-brand {
            display: none;
            color: #111c35;
            font-size: 25px;
            font-weight: 800;
            margin-bottom: 35px;
        }

        .mobile-brand span {
            color: #2563eb;
        }

        .heading {
            margin-bottom: 32px;
        }

        .heading h2 {
            color: #172033;
            font-size: 31px;
            margin-bottom: 10px;
        }

        .heading p {
            color: #788398;
            font-size: 15px;
        }

        .error {
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
            padding: 13px;
            border-radius: 9px;
            margin-bottom: 22px;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 21px;
        }

        label {
            display: block;
            color: #344054;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 9px;
        }

        input {
            width: 100%;
            padding: 14px 15px;
            border: 1px solid #dce1eb;
            border-radius: 9px;
            font-size: 15px;
            background: white;
            transition: 0.2s;
        }

        input:focus {
            outline: none;
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37,99,235,0.12);
        }

        button {
            width: 100%;
            padding: 15px;
            border: none;
            border-radius: 9px;
            background: #2563eb;
            color: white;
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

        .register-link {
            text-align: center;
            margin-top: 27px;
            color: #788398;
            font-size: 14px;
        }

        .register-link a {
            color: #2563eb;
            text-decoration: none;
            font-weight: 700;
        }

        .register-link a:hover {
            text-decoration: underline;
        }

        @media (max-width: 800px) {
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
            <h1>Everything you need, all in one marketplace.</h1>
            <p>
                Discover products, connect with sellers, and enjoy
                a simpler way to shop online.
            </p>
        </div>

        <div class="left-footer">
            © 2026 MarketHub. All rights reserved.
        </div>
    </section>

    <main class="right-panel">
        <div class="login-container">

            <div class="mobile-brand">Market<span>Hub</span></div>

            <div class="heading">
                <h2>Welcome back!</h2>
                <p>Enter your details to access your account.</p>
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/login" method="POST">

                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email"
                           placeholder="you@example.com" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password"
                           placeholder="Enter your password" required>
                </div>

                <button type="submit">Sign In</button>

            </form>

            <div class="register-link">
                Don't have an account?
                <a href="${pageContext.request.contextPath}/register">Create an account</a>
            </div>

        </div>
    </main>

</body>
</html>
