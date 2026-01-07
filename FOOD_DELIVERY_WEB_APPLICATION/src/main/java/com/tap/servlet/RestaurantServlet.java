package com.tap.servlet;




import java.io.IOException;



import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.tap.daoimp.RestaurantDaoImp;

@WebServlet("/restaurants")
public class RestaurantServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        RestaurantDaoImp dao = new RestaurantDaoImp();
        req.setAttribute("restaurants", dao.getAllRestaurants());
        req.getRequestDispatcher("restaurant.jsp").forward(req, resp);
    }
}
