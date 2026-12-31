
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
import java.util.List;

@WebServlet("/admin/users")
public class AdminUserServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<User> users = userDAO.getAllUsers();

        request.setAttribute("users", users);

        request.getRequestDispatcher(
            "/WEB-INF/views/admin-users.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            !"ADMIN".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            int userId = Integer.parseInt(
                request.getParameter("userId")
            );

            String status = request.getParameter("status");

            boolean updated =
                userDAO.updateUserStatus(userId, status);

            String message = updated
                ? "User status updated successfully."
                : "Could not update user status.";

            response.sendRedirect(
                request.getContextPath()
                + "/admin/users?message="
                + java.net.URLEncoder.encode(
                    message,
                    java.nio.charset.StandardCharsets.UTF_8
                )
            );

        } catch (NumberFormatException e) {
            response.sendRedirect(
                request.getContextPath() + "/admin/users"
            );
        }
    }
}
