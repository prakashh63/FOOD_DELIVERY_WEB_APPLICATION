<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.*, java.util.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Your Cart | FoodieHub</title>

<style>
/* ---------- GLOBAL ---------- */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Arial, sans-serif;
}

body {
    background:
        linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)),
        url("image/main_restaurant_background.jpg");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
    min-height: 100vh;
    padding-bottom: 140px;
    color: #fff;
}

/* ---------- NAVBAR ---------- */
.navbar {
    background: rgba(0,0,0,0.65);
    backdrop-filter: blur(14px);
    -webkit-backdrop-filter: blur(14px);
    padding: 16px 60px; /* proper padding on sides */
    display: flex;
    justify-content: space-between; /* left & right spread */
    align-items: center;
    box-shadow: 0 6px 25px rgba(0,0,0,0.7);
    position: sticky;
    top: 0;
    z-index: 100;
    border-radius: 0 0 20px 20px;
    flex-wrap: wrap; /* allows wrapping on small screens */
}

/* left side */
.nav-left {
    display: flex;
    align-items: center;
    gap: 40px; /* bigger gap between logo and links */
}

.logo {
    font-size: 28px;
    font-weight: 800;
    color: #ff784e;
}

/* links */
.nav-left a {
    text-decoration: none;
    font-weight: 600;
    color: #f1f1f1;
    font-size: 16px;
    transition: 0.3s;
}

.nav-left a:hover {
    color: #ff784e;
}

/* right side */
.nav-right {
    display: flex;
    align-items: center;
    gap: 25px; /* spacing between cart, username, and buttons */
}

.nav-right a,
.nav-right span {
    text-decoration: none;
    font-weight: 600;
    color: #f1f1f1;
    font-size: 16px;
    transition: 0.3s;
}

.nav-right a:hover {
    color: #ff784e;
}

/* ---------- BUTTON ---------- */
.btn {
    background: linear-gradient(135deg, #ff5722, #ff8a50);
    color: white !important;
    padding: 10px 18px;
    border-radius: 30px;
    font-weight: 700;
    box-shadow: 0 6px 18px rgba(255,87,34,0.6);
    transition: 0.3s;
}

.btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 25px rgba(255,87,34,0.85);
}

/* ---------- PAGE TITLE ---------- */
.page-title {
    text-align: center;
    margin: 30px 0;
    font-size: 36px;
    font-weight: 800;
}

/* ---------- CART TABLE ---------- */
.cart-wrapper {
    max-width: 950px;
    margin: auto;
    padding: 0 20px;
}

.cart-table {
    width: 100%;
    border-collapse: collapse;
    background: rgba(0,0,0,0.65); /* dark transparent */
    backdrop-filter: blur(12px); /* glass effect */
    -webkit-backdrop-filter: blur(12px);
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 12px 30px rgba(0,0,0,0.6);
    color: #fff; /* text white for visibility */
}

.cart-table thead {
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(6px);
}

.cart-table th {
    padding: 18px;
    text-align: left;
    font-size: 15px;
    color: #fff;
}

.cart-table td {
    padding: 16px 14px;
    border-top: 1px solid rgba(255,255,255,0.1);
    vertical-align: middle;
    color: #fff;
}

.food-name {
    font-weight: 700;
    font-size: 16px;
}

.food-price {
    font-weight: 600;
    color: #ff8a50;
}

/* ---------- QTY BOX ---------- */
.qty-box {
    display: inline-flex;
    align-items: center;
    border: 1px solid #444;
    border-radius: 20px;
    overflow: hidden;
    background: rgba(0,0,0,0.3);
}

.qty-box button {
    width: 36px;
    height: 36px;
    border: none;
    background: linear-gradient(135deg, #ff5722, #ff8a50);
    color: white;
    font-size: 18px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.3s;
}

.qty-box button:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 18px rgba(255,87,34,0.6);
}

.qty-box span {
    padding: 0 16px;
    font-weight: 700;
    color: #fff;
}

/* ---------- DELETE BUTTON ---------- */
.delete-btn {
    background: linear-gradient(135deg, #ff5722, #ff8a50);
    border: none;
    font-size: 16px;
    padding: 6px 12px;
    border-radius: 12px;
    cursor: pointer;
    color: white;
    transition: 0.3s;
}

.delete-btn:hover {
    box-shadow: 0 6px 18px rgba(255,87,34,0.6);
    transform: translateY(-2px);
}

/* ---------- EMPTY CART ---------- */
.empty {
    text-align: center;
    font-size: 22px;
    padding: 60px;
    color: #fff;
}

/* ---------- CHECKOUT BAR ---------- */
.checkout-bar {
    position: fixed;
    bottom: 0;
    left: 0;
    width: 100%;
    background: rgba(0,0,0,0.65);
    backdrop-filter: blur(14px);
    -webkit-backdrop-filter: blur(14px);
    padding: 16px 60px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 -6px 20px rgba(0,0,0,0.5);
    z-index: 50;
}

.checkout-btn {
    background: linear-gradient(135deg, #ff5722, #ff8a50);
    color: white;
    border: none;
    padding: 14px 32px;
    border-radius: 30px;
    font-size: 18px;
    cursor: pointer;
    font-weight: 700;
    box-shadow: 0 6px 18px rgba(255,87,34,0.6);
    transition: 0.3s;
}

.checkout-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 25px rgba(255,87,34,0.85);
}

/* ---------- EMPTY CART PROFESSIONAL STYLE ---------- */
.empty-cart {
    text-align: center;
    margin-top: 80px;
    padding: 40px 20px;
    background: rgba(0,0,0,0.65); /* dark glass effect */
    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);
    border-radius: 20px;
    max-width: 450px;
    margin-left: auto;
    margin-right: auto;
    box-shadow: 0 12px 30px rgba(0,0,0,0.45);
}

.empty-text {
    font-size: 24px;
    font-weight: 700;
    color: #fff;
    margin-bottom: 25px;
}

.empty-btn {
    background: linear-gradient(135deg, #ff5722, #ff8a50);
    color: #fff;
    padding: 14px 32px;
    font-size: 16px;
    font-weight: 700;
    border-radius: 30px;
    display: inline-block;
    text-decoration: none;
    box-shadow: 0 6px 18px rgba(255,87,34,0.6);
    transition: 0.3s;
}

.empty-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 25px rgba(255,87,34,0.85);
}

/* ---------- ADD MORE ITEMS BUTTON ---------- */
.add-more-items {
    text-align: center;
    margin: 20px 0; /* spacing from table */
}

.small-btn {
    background: linear-gradient(135deg, #ff5722, #ff8a50);
    color: #fff;
    padding: 8px 20px;   /* smaller than main buttons */
    font-size: 14px;
    font-weight: 600;
    border-radius: 20px;
    display: inline-block;
    text-decoration: none;
    box-shadow: 0 4px 12px rgba(255,87,34,0.5);
    transition: 0.3s;
}

.small-btn:hover {
    transform: translateY(-1px);
    box-shadow: 0 6px 18px rgba(255,87,34,0.7);
}


</style>


</head>

<body>

<%
String username = (String) session.getAttribute("username");
Cart cart = (Cart) session.getAttribute("cart");
double total = 0;
%>

<!-- ===== NAVBAR ===== -->
<div class="navbar">
    <div class="nav-left">
        <span class="logo">🍔 FoodieHub</span>
        <a href="restaurants">Home</a>
        <a href="restaurants">Restaurants</a>
    </div>

    <div class="nav-right">
        <a href="cart">🛒 Cart</a>
        <% if(username != null){ %>
            <span>Hello <b><%= username %></b></span>
            <a href="logout" class="btn">Logout</a>
        <% } else { %>
            <a href="login.jsp" class="btn">Login</a>
        <% } %>
    </div>
</div>

<h2 class="page-title">Your Cart</h2>

<div class="cart-wrapper">

<%
if(cart != null && !cart.getItems().isEmpty()){
%>

<table class="cart-table">
    <thead>
        <tr>
            <th>Item</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Subtotal</th>
            <th></th>
        </tr>
    </thead>
    <tbody>

    <%
    for(CartItem i : cart.getItems().values()){
        total += i.getSubtotal();
    %>

        <tr>
            <td class="food-name"><%= i.getName() %></td>
            <td class="food-price">₹<%= i.getPrice() %></td>

            <td>
                <div class="qty-box">
                    <!-- MINUS -->
                    <form action="cart" method="get">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="itemId" value="<%= i.getItemId() %>">
                        <input type="hidden" name="quantity" value="<%= i.getQuantity() - 1 %>">
                        <button type="submit">−</button>
                    </form>

                    <span><%= i.getQuantity() %></span>

                    <!-- PLUS -->
                    <form action="cart" method="get">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="itemId" value="<%= i.getItemId() %>">
                        <input type="hidden" name="quantity" value="<%= i.getQuantity() + 1 %>">
                        <button type="submit">+</button>
                    </form>
                </div>
            </td>

            <td><b>₹<%= i.getSubtotal() %></b></td>

            <td>
                <form action="cart" method="get">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="itemId" value="<%= i.getItemId() %>">
                    <button class="delete-btn">🗑</button>
                </form>
            </td>
        </tr>

    <%
    }
    %>

    </tbody>
</table>
</div>

<div class="add-more-items">
    <a href="restaurants" class="btn small-btn">Add More Items</a>
</div>

<!-- ===== CHECKOUT BAR ===== -->
<div class="checkout-bar">
    <div><b>Total ₹<%= String.format("%.2f", total) %></b></div>

    <% if(session.getAttribute("userId") != null){ %>
        <form action="checkout.jsp">
            <button class="checkout-btn">Checkout</button>
        </form>
    <% } else { %>
        <a href="login.jsp">
            <button class="checkout-btn">Login to Order</button>
        </a>
    <% } %>
</div>

<%
} else {
%>
    <div class="empty-cart">
   	 	<p class="empty-text">Your cart is empty 🍽️</p>
    	<a href="restaurants" class="btn empty-btn">Add Items</a>
	</div>

<%
}
%>
</body>
</html>
