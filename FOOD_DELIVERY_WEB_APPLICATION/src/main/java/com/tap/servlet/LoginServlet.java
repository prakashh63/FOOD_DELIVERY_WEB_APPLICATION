

package com.tap.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.tap.connection.DBConnection;
import com.tap.model.User;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {

        String loginValue = req.getParameter("username"); // can be username OR email
        String password   = req.getParameter("password");
        String redirect   = req.getParameter("redirect");

        if (loginValue == null || password == null ||
            loginValue.isEmpty() || password.isEmpty()) {

            resp.sendRedirect("login.jsp?error=Please+enter+login+details");
            return;
        }

        loginValue = loginValue.trim();
        password   = password.trim();

        String sql = "SELECT id, username, email FROM users " +
                     "WHERE (username=? OR email=?) AND password=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, loginValue);
            ps.setString(2, loginValue);
            ps.setString(3, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession session = req.getSession(true);

                // ✅ Create a full User object
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));

                // ✅ Store User object in session
                session.setAttribute("user", user);

                // ✅ Optional: store separate attributes too
                session.setAttribute("userId", user.getId());
                session.setAttribute("username", user.getUsername());

                // redirect after login
                if (redirect != null && !redirect.isEmpty()) {
                    resp.sendRedirect(redirect);
                } else {
                    resp.sendRedirect("restaurants"); // or "restaurants"
                }

            } else {
                resp.sendRedirect(
                    "login.jsp?error=Invalid+username/email+or+password"
                    + (redirect != null ? "&redirect=" + redirect : "")
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("login.jsp?error=Server+error");
        }
    }
}

