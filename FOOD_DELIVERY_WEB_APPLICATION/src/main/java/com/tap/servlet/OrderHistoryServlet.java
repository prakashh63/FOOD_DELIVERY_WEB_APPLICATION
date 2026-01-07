package com.tap.servlet;

import java.io.IOException;
import java.util.List;

import com.tap.daoimp.OrderDaoImp;
import com.tap.daoimp.OrderItemDaoImp;
import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/orders") // ✅ Changed mapping to /orders
public class OrderHistoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
       
        User user = (User) session.getAttribute("user");
//        System.out.println(user);
        
        
        
        
        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int userId = user.getId();
        String username = user.getUsername();

        // Fetch orders
        OrderDaoImp orderDao = new OrderDaoImp();
        OrderItemDaoImp itemDao = new OrderItemDaoImp();
        List<Order> orders = orderDao.getOrdersByUserId(userId);

        // Fetch items for each order
        for (Order o : orders) {
            List<OrderItem> items = itemDao.getItemsByOrderId(o.getId());
            o.setItems(items);
        }

        req.setAttribute("orders", orders);
        req.setAttribute("username", username);

        // Forward to JSP
        req.getRequestDispatcher("orderhistory.jsp").forward(req, resp);
    }
}
