package com.tap.model;

public class CartItem {

    private final int itemId;   // Item ID should not change
    private final String name;  // Name should not change
    private double price;       // Price can change (offers, discounts)
    private int quantity;       // Quantity must be >= 0

    // Constructor
    public CartItem(int itemId, String name, double price, int quantity) {
        if (price < 0) throw new IllegalArgumentException("Price cannot be negative");
        if (quantity < 0) throw new IllegalArgumentException("Quantity cannot be negative");

        this.itemId = itemId;
        this.name = name;
        this.price = price;
        this.quantity = quantity;
    }

    // Getters
    public int getItemId() {
        return itemId;
    }

    public String getName() {
        return name;
    }

    public double getPrice() {
        return price;
    }

    public int getQuantity() {
        return quantity;
    }

    // Setters
    public void setPrice(double price) {
        if (price < 0) throw new IllegalArgumentException("Price cannot be negative");
        this.price = price;
    }

    public void setQuantity(int quantity) {
        if (quantity < 0) throw new IllegalArgumentException("Quantity cannot be negative");
        this.quantity = quantity;
    }

    // ✅ Convenience method: get subtotal for this item
    public double getSubtotal() {
        return price * quantity;
    }

    @Override
    public String toString() {
        return String.format("CartItem [id=%d, name=%s, price=%.2f, qty=%d, subtotal=%.2f]",
                             itemId, name, price, quantity, getSubtotal());
    }
}
