
package com.marketplace.controller;

import com.marketplace.dao.UserDAO;
import com.marketplace.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/WEB-INF/views/login.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null
                || email.isBlank() || password.isBlank()) {

            request.setAttribute("error", "Please enter your email and password.");
            request.getRequestDispatcher("/WEB-INF/views/login.jsp")
                    .forward(request, response);
            return;
        }

        User user = userDAO.authenticateUser(
                email.trim(),
                password
        );

        if (user == null) {
            request.setAttribute("error",
                    "Invalid email or password, or your account is blocked.");
            request.getRequestDispatcher("/WEB-INF/views/login.jsp")
                    .forward(request, response);
            return;
        }

        // Prevent session fixation
        HttpSession oldSession = request.getSession(false);

        if (oldSession != null) {
            oldSession.invalidate();
        }

        // Create authenticated session
        HttpSession session = request.getSession(true);
        session.setAttribute("userId", user.getUserId());
        session.setAttribute("fullName", user.getFullName());
        session.setAttribute("email", user.getEmail());
        session.setAttribute("role", user.getRole());

        session.setMaxInactiveInterval(30 * 60);

        // Redirect according to role
        switch (user.getRole()) {

            case "ADMIN":
                response.sendRedirect(
                        request.getContextPath() + "/admin/dashboard");
                break;

            case "SELLER":
                response.sendRedirect(
                        request.getContextPath() + "/seller/dashboard");
                break;

            case "CUSTOMER":
                response.sendRedirect(
                        request.getContextPath() + "/customer/dashboard");
                break;

            default:
                session.invalidate();
                response.sendError(HttpServletResponse.SC_FORBIDDEN);
        }
    }
}
