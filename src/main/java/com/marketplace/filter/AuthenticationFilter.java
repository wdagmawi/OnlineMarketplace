
package com.marketplace.filter;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebFilter(urlPatterns = {
        "/admin/*",
        "/seller/*",
        "/customer/*"
})
public class AuthenticationFilter implements Filter {

    @Override
    public void doFilter(jakarta.servlet.ServletRequest request,
                         jakarta.servlet.ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest =
                (HttpServletRequest) request;

        HttpServletResponse httpResponse =
                (HttpServletResponse) response;

        HttpSession session = httpRequest.getSession(false);

        // Check whether the user is logged in
        if (session == null || session.getAttribute("userId") == null) {
            httpResponse.sendRedirect(
                    httpRequest.getContextPath() + "/login"
            );
            return;
        }

        String userRole = (String) session.getAttribute("role");
        String path = httpRequest.getServletPath();

        String requiredRole = null;

        if (path.startsWith("/admin/")) {
            requiredRole = "ADMIN";
        } else if (path.startsWith("/seller/")) {
            requiredRole = "SELLER";
        } else if (path.startsWith("/customer/")) {
            requiredRole = "CUSTOMER";
        }

        // Check whether the user has permission
        if (requiredRole == null || !requiredRole.equals(userRole)) {
            httpResponse.sendError(
                    HttpServletResponse.SC_FORBIDDEN,
                    "You do not have permission to access this page."
            );
            return;
        }

        chain.doFilter(request, response);
    }
}
