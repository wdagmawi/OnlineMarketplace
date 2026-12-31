
package com.marketplace.controller;

import com.marketplace.dao.ReviewDAO;
import com.marketplace.model.Review;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/customer/reviews")
public class ReviewServlet extends HttpServlet {

    private ReviewDAO reviewDAO;

    @Override
    public void init() {
        reviewDAO = new ReviewDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String productIdParam = request.getParameter("productId");

        try {
            int productId = Integer.parseInt(productIdParam);

            int customerId = (Integer) session.getAttribute("userId");

            List<Review> reviews =
                    reviewDAO.getReviewsByProduct(productId);

            boolean purchased =
                    reviewDAO.hasPurchasedProduct(customerId, productId);

            boolean alreadyReviewed =
                    reviewDAO.hasReviewedProduct(customerId, productId);

            request.setAttribute("productId", productId);
            request.setAttribute("reviews", reviews);
            request.setAttribute("purchased", purchased);
            request.setAttribute("alreadyReviewed", alreadyReviewed);

            request.getRequestDispatcher(
                    "/WEB-INF/views/product-reviews.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(
                    request.getContextPath() + "/customer/products");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int customerId = (Integer) session.getAttribute("userId");

        try {
            int productId = Integer.parseInt(
                    request.getParameter("productId"));

            int rating = Integer.parseInt(
                    request.getParameter("rating"));

            String comment = request.getParameter("comment");

            boolean success = reviewDAO.addReview(
                    customerId, productId, rating, comment);

            if (success) {
                response.sendRedirect(
                        request.getContextPath()
                        + "/customer/reviews?productId=" + productId
                        + "&success=true");
            } else {
                response.sendRedirect(
                        request.getContextPath()
                        + "/customer/reviews?productId=" + productId
                        + "&error=true");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(
                    request.getContextPath() + "/customer/products");
        }
    }
}
