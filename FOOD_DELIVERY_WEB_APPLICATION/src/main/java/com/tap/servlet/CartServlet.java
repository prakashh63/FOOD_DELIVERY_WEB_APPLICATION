package com.tap.servlet;

import java.io.IOException;

import com.tap.model.Cart;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(true);

        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        String action = req.getParameter("action");

        if (action != null) {
            try {
                switch (action) {

                    case "add":
                        addItem(req, cart);
                        break;

                    case "update":
                        updateItem(req, cart);
                        break;

                    case "delete":
                        deleteItem(req, cart);
                        break;

                    case "clear":
                        cart.clear();
                        break;
                }
            } catch (Exception e) {
                e.printStackTrace(); // safety
            }
        }

        // ✅ ALWAYS REDIRECT (NO FORWARD)
        resp.sendRedirect("cartitem.jsp");
    }

    // ================= ADD =================
    private void addItem(HttpServletRequest req, Cart cart) {

        int itemId = Integer.parseInt(req.getParameter("itemId"));
        String name = req.getParameter("name");
        double price = Double.parseDouble(req.getParameter("price"));

        cart.addItem(itemId, name, price);
    }

    // ================= UPDATE =================
    private void updateItem(HttpServletRequest req, Cart cart) {

        int itemId = Integer.parseInt(req.getParameter("itemId"));
        int quantity = Integer.parseInt(req.getParameter("quantity"));

        cart.updateQuantity(itemId, quantity);
    }

    // ================= DELETE =================
    private void deleteItem(HttpServletRequest req, Cart cart) {

        int itemId = Integer.parseInt(req.getParameter("itemId"));
        cart.removeItem(itemId);
    }
}
