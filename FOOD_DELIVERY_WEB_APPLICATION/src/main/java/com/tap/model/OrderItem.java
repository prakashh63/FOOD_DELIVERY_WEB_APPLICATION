package com.tap.model;

public class OrderItem {

    private int orderId;
    private int menuId;
    private int quantity;
    private double itemTotal;
    private String menuName;

    public OrderItem() {}

	public OrderItem(int orderId, int menuId, int quantity, double itemTotal, String menuName) {
		super();
		this.orderId = orderId;
		this.menuId = menuId;
		this.quantity = quantity;
		this.itemTotal = itemTotal;
		this.menuName = menuName;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public int getMenuId() {
		return menuId;
	}

	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public double getItemTotal() {
		return itemTotal;
	}

	public void setItemTotal(double itemTotal) {
		this.itemTotal = itemTotal;
	}

	public String getMenuName() {
		return menuName;
	}

	public void setMenuName(String menuName) {
		this.menuName = menuName;
	}

	@Override
	public String toString() {
		return "OrderItem [orderId=" + orderId + ", menuId=" + menuId + ", quantity=" + quantity + ", itemTotal="
				+ itemTotal + ", menuName=" + menuName + "]";
	}
	
	

    
}
