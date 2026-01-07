package com.tap.servlet;





import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.tap.connection.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String u = req.getParameter("username");
        String e = req.getParameter("email");
        String p = req.getParameter("password");

        String sql = "INSERT INTO users(username,email,password) VALUES(?,?,?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, u);
            ps.setString(2, e);
            ps.setString(3, p);
            ps.executeUpdate();
            resp.sendRedirect("register_success.jsp");
        } catch (Exception ex) {
            ex.printStackTrace();
            resp.sendRedirect("register.jsp");
        }
    }
}
