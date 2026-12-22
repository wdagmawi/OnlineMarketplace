
package com.marketplace.controller;

import com.marketplace.dao.UserDAO;
import com.marketplace.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/WEB-INF/views/register.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String role = request.getParameter("role");

        if (fullName == null || email == null || password == null
                || role == null
                || fullName.isBlank() || email.isBlank()
                || password.isBlank()) {

            request.setAttribute("error", "Please fill in all required fields.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp")
                   .forward(request, response);
            return;
        }

        // Public registration is only for customers and sellers.
        if (!role.equals("CUSTOMER") && !role.equals("SELLER")) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        if (password.length() < 8) {
            request.setAttribute("error",
                    "Password must contain at least 8 characters.");
            request.getRequestDispatcher("/WEB-INF/views/register.jsp")
                   .forward(request, response);
            return;
        }

        User user = new User();

        user.setFullName(fullName.trim());
        user.setEmail(email.trim());
        user.setPassword(password);
        user.setPhone(phone);
        user.setRole(role);

       

        boolean registered = userDAO.registerUser(user);

        

        if (registered) {
            request.setAttribute("success",
                    "Registration successful! You can now log in.");
        } else {
            request.setAttribute("error",
                    "Registration failed. The email may already be registered.");
        }

        request.getRequestDispatcher("/WEB-INF/views/register.jsp")
               .forward(request, response);
    }
}
