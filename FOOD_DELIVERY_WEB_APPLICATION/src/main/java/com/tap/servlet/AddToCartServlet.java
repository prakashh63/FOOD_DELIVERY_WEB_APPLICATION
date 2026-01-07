package com.tap.servlet;

import java.io.IOException;

import com.tap.model.Cart;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addtocart")
public class AddToCartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int menuId = Integer.parseInt(req.getParameter("menuId"));
        String name = req.getParameter("name");
        double price = Double.parseDouble(req.getParameter("price"));

        HttpSession session = req.getSession();
        Cart cart = (Cart) session.getAttribute("cart");

        // ✅ create cart if not exists
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        // ✅ correct method usage
        cart.addItem(menuId, name, price);

        resp.sendRedirect("cartitem.jsp");
    }
}
