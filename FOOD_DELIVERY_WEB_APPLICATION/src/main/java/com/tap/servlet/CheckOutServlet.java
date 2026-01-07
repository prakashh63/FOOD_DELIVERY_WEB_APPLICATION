//package com.tap.servlet;
//
//
//
//import java.io.IOException;
//import java.sql.Timestamp;
//
//import com.tap.daoimp.OrderDaoImp;
//import com.tap.model.Cart;
//import com.tap.model.Order;
//import com.tap.model.OrderItem;
//import com.tap.model.User;
//
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//import jakarta.servlet.http.HttpSession;
//
//@WebServlet("/checkout")
//public class CheckOutServlet extends HttpServlet {
//
//    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
//            throws IOException {
//
//        HttpSession session = req.getSession();
//        Cart cart = (Cart) session.getAttribute("cart");
//        User user = (User) session.getAttribute("user");
//        Integer restaurantId = (Integer) session.getAttribute("restaurantId");
//
//        if (cart == null || cart.getItems().isEmpty() || user == null) {
//            resp.sendRedirect("checkout.jsp");
//            return;
//        }
//
//        double total = cart.getTotalPrice();
//
//        Order order = new Order();
//        order.setId(user.getId());
//        order.setRestaurantId(restaurantId);
//        order.setTotal(total);
//        order.setPaymentMode("COD");
//        order.setStatus("PLACED");
//        order.setOrderDate(new Timestamp(System.currentTimeMillis()));
//
//        OrderDaoImp dao = new OrderDaoImp();
//        int orderId = dao.addOrder(order);
//
//        cart.getItems().values().forEach(item -> {
//            dao.addOrder(order);
//        });
//
//        session.removeAttribute("cart");
//        resp.sendRedirect("orderconfirmation.jsp");
//    }
//}
package com.tap.servlet;

import java.io.IOException;
import java.sql.Timestamp;

import com.tap.daoimp.OrderDaoImp;
import com.tap.daoimp.OrderItemDaoImp;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.model.User;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckOutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        User user = (User) session.getAttribute("user");
        Integer restaurantId = (Integer) session.getAttribute("restaurantId");

        // If cart or user is empty, redirect to checkout page
        if (cart == null || cart.getItems().isEmpty() || user == null) {
            resp.sendRedirect("checkout.jsp");
            return;
        }

        double total = cart.getTotalPrice();

        // 1️⃣ Create order object
        Order order = new Order();
        order.setUserId(user.getId()); // <-- set user ID correctly
        order.setRestaurantId(restaurantId != null ? restaurantId : 0);
        order.setTotal(total);
        order.setPaymentMode("COD");
        order.setStatus("PLACED");
        order.setOrderDate(new Timestamp(System.currentTimeMillis()));

        // 2️⃣ Save order in database
        OrderDaoImp orderDao = new OrderDaoImp();
        int orderId = orderDao.addOrder(order); // This gives the generated order ID

        // 3️⃣ Save each cart item as OrderItem
        OrderItemDaoImp itemDao = new OrderItemDaoImp();
        for (CartItem cartItem : cart.getItems().values()) {
            OrderItem oi = new OrderItem();
            oi.setOrderId(orderId);
            oi.setMenuId(cartItem.getItemId()); // menu/item ID
            oi.setQuantity(cartItem.getQuantity());
            oi.setItemTotal(cartItem.getSubtotal());

            itemDao.addOrderItem(oi); // Insert into order_items table
        }

        // 4️⃣ Clear cart
        session.removeAttribute("cart");

        // 5️⃣ Redirect to order confirmation page
        resp.sendRedirect("orderconfirmation.jsp");
    }
}

