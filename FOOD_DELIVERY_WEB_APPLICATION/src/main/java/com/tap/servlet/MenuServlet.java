package com.tap.servlet;

import java.io.IOException;
import java.util.List;

import com.tap.daoimp.MenuDaoImp;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 1️⃣ Read restaurantId from URL
        int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

        // 2️⃣ Store restaurantId in session (VERY IMPORTANT)
        HttpSession session = req.getSession();
        session.setAttribute("restaurantId", restaurantId);

        // 3️⃣ Fetch menu items
        MenuDaoImp menuDao = new MenuDaoImp();
        List<Menu> menuList = menuDao.getMenuByRestaurantId(restaurantId);

        // 4️⃣ Send menu list to JSP
        req.setAttribute("menuList", menuList);

        // 5️⃣ Forward to menu page
        req.getRequestDispatcher("menu.jsp").forward(req, resp);
    }
}
