package com.tap.model;

import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

public class Cart {

    // Key = itemId, Value = CartItem
    private final Map<Integer, CartItem> items = new HashMap<>();

    // ✅ Get all items (unmodifiable for safety)
    public Map<Integer, CartItem> getItems() {
        return Collections.unmodifiableMap(items);
    }

    // ✅ Add item to cart (increment if already exists)
    public void addItem(int itemId, String name, double price) {
        if (items.containsKey(itemId)) {
            CartItem item = items.get(itemId);
            item.setQuantity(item.getQuantity() + 1);
        } else {
            items.put(itemId, new CartItem(itemId, name, price, 1));
        }
    }

    // ✅ Remove item from cart
    public void removeItem(int itemId) {
        items.remove(itemId);
    }

    // ✅ Update quantity of an item
    public void updateQuantity(int itemId, int quantity) {
        if (items.containsKey(itemId)) {
            if (quantity <= 0) {
                items.remove(itemId);
            } else {
                items.get(itemId).setQuantity(quantity);
            }
        }
    }

    // ✅ Increment quantity of an item by n
    public void incrementQuantity(int itemId, int amount) {
        if (amount <= 0 || !items.containsKey(itemId)) return;
        CartItem item = items.get(itemId);
        item.setQuantity(item.getQuantity() + amount);
    }

    // ✅ Decrement quantity of an item by n
    public void decrementQuantity(int itemId, int amount) {
        if (amount <= 0 || !items.containsKey(itemId)) return;
        CartItem item = items.get(itemId);
        int newQty = item.getQuantity() - amount;
        if (newQty <= 0) {
            items.remove(itemId);
        } else {
            item.setQuantity(newQty);
        }
    }

    // ✅ Total price of all items in cart (uses CartItem.getSubtotal)
    public double getTotalPrice() {
        return items.values().stream()
                    .mapToDouble(CartItem::getSubtotal)
                    .sum();
    }

    // ✅ Total number of items (sum of quantities)
    public int getTotalItems() {
        return items.values().stream()
                    .mapToInt(CartItem::getQuantity)
                    .sum();
    }

    // ✅ Check if cart contains a specific item
    public boolean containsItem(int itemId) {
        return items.containsKey(itemId);
    }

    // ✅ Clear entire cart
    public void clear() {
        items.clear();
    }

    @Override
    public String toString() {
        return String.format("Cart [totalItems=%d, totalPrice=%.2f, items=%s]",
                getTotalItems(), getTotalPrice(), items.values());
    }
}
