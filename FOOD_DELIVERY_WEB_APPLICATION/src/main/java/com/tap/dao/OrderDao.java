package com.tap.dao;

import java.util.List;

import com.tap.model.Order;

public interface OrderDao {
    int addOrder(Order order);
    List<Order> getOrdersByUserId(int userId);
}
