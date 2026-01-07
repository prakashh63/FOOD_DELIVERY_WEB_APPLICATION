package com.tap.model;

import java.sql.Timestamp;
import java.util.List;

import com.tap.dao.OrderDao;

public class Order {

    private int id;
    private int userId;
    private double total;
    private Timestamp orderDate;
    private String status;
    private String paymentMode;
    private int restaurantId;
    
    
    
    private List<OrderItem> items;

    public List<OrderItem> getItems() { return items; }
    public void setItems(List<OrderItem> items) { this.items = items; }
  



    public Order() {}

    public Order(int id, int userId, double total, Timestamp orderDate,
                 String status, String paymentMode, int restaurantId) {
        this.id = id;
        this.userId = userId;
        this.total = total;
        this.orderDate = orderDate;
        this.status = status;
        this.paymentMode = paymentMode;
        this.restaurantId = restaurantId;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public double getTotal() {
        return total;
    }

    public void setTotal(double total) {
        this.total = total;
    }

    public Timestamp getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Timestamp orderDate) {
        this.orderDate = orderDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getPaymentMode() {
        return paymentMode;
    }

    public void setPaymentMode(String paymentMode) {
        this.paymentMode = paymentMode;
    }

    public int getRestaurantId() {
        return restaurantId;
    }

    public void setRestaurantId(int restaurantId) {
        this.restaurantId = restaurantId;
    }

    @Override
    public String toString() {
        return "Order [id=" + id + ", userId=" + userId + ", total=" + total +
               ", orderDate=" + orderDate + ", status=" + status +
               ", paymentMode=" + paymentMode + ", restaurantId=" + restaurantId + "]";
    }
	
}
