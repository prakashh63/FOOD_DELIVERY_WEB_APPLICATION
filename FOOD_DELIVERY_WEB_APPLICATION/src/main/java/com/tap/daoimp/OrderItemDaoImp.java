package com.tap.daoimp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.connection.DBConnection;
import com.tap.dao.OrderItemDao;
import com.tap.model.OrderItem;

public class OrderItemDaoImp implements OrderItemDao {

    @Override
    public void addOrderItem(OrderItem oi) {

        String sql = "INSERT INTO order_items " +
                     "(order_id, menu_id, quantity, item_total) " +
                     "VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, oi.getOrderId());
            ps.setInt(2, oi.getMenuId());
            ps.setInt(3, oi.getQuantity());
            ps.setDouble(4, oi.getItemTotal());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    
    
    public List<OrderItem> getItemsByOrderId(int orderId) {
    	List<OrderItem> list = new ArrayList<>();

        String sql = 
            "SELECT oi.order_id, oi.menu_id, m.name AS menu_name, " +
            "oi.quantity, oi.item_total " +
            "FROM order_items oi " +
            "JOIN menu m ON oi.menu_id = m.id " +
            "WHERE oi.order_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                OrderItem oi = new OrderItem();
                oi.setOrderId(rs.getInt("order_id"));
                oi.setMenuId(rs.getInt("menu_id"));
                oi.setMenuName(rs.getString("menu_name")); // ✅ IMPORTANT
                oi.setQuantity(rs.getInt("quantity"));
                oi.setItemTotal(rs.getDouble("item_total"));
                list.add(oi);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    


}
