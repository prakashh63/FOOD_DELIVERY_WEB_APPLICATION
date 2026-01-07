package com.tap.dao;

import java.util.List;

import com.tap.model.OrderItem;

public interface OrderItemDao {
    void addOrderItem(OrderItem orderItem);
    List<OrderItem> getItemsByOrderId(int orderId);
}
