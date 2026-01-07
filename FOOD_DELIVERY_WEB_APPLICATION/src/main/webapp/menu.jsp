<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.tap.model.Menu" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FoodieHub | Menu</title>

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
        linear-gradient(rgba(0,0,0,0.70), rgba(0,0,0,0.70)),
        url("image/main_restaurant_background.jpg");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
    min-height: 100vh;
}

/* ---------- NAVBAR ---------- */
.navbar {
    background: rgba(0,0,0,0.65);
    backdrop-filter: blur(14px);
    -webkit-backdrop-filter: blur(14px);

    padding: 16px 50px;
    display: flex;
    justify-content: space-between;
    align-items: center;

    box-shadow:
        0 6px 25px rgba(0,0,0,0.7),
        inset 0 1px 0 rgba(255,255,255,0.08);

    position: sticky;
    top: 0;
    z-index: 100;
}

.nav-left,
.nav-right {
    display: flex;
    align-items: center;
    gap: 22px;
}

.logo {
    font-size: 28px;
    font-weight: 800;
    color: #ff784e;
}

.nav-left a,
.nav-right a,
.nav-right span {
    text-decoration: none;
    font-weight: 600;
    color: #f1f1f1;
    transition: 0.3s;
}

.nav-left a:hover,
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

/* ---------- HEADER ---------- */
.header {
    text-align: center;
    padding: 80px 20px 40px;
    color: #ffffff;
}

.header h2 {
    font-size: 40px;
    font-weight: 800;
}

.header p {
    font-size: 18px;
    opacity: 0.9;
}

/* ---------- MENU GRID ---------- */
.container {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
    gap: 30px;
    padding: 40px 70px 80px;
}

/* ---------- FOOD ITEM CARD ---------- */
.item {
    background: rgba(255,255,255,0.97);
    border-radius: 20px;
    overflow: hidden;
    transition: transform 0.4s ease, box-shadow 0.4s ease;
    box-shadow: 0 12px 30px rgba(0,0,0,0.45), inset 0 1px 0 rgba(255,255,255,0.6);
}

.item:hover {
    transform: translateY(-10px);
    box-shadow: 0 22px 45px rgba(0,0,0,0.65), inset 0 1px 0 rgba(255,255,255,0.7);
}

/* IMAGE */
.item img {
    width: 100%;
    height: 180px;
    object-fit: cover;
    filter: contrast(1.05) saturate(1.1);
    transition: transform 0.4s ease;
}

.item:hover img {
    transform: scale(1.08);
}

/* CONTENT */
.item-content {
    padding: 18px;
}

.item-content h3 {
    font-size: 20px;
    color: #ff5722;
    font-weight: 700;
    margin-bottom: 8px;
}

.price {
    color: #4caf50;
    font-size: 16px;
    font-weight: bold;
    margin-bottom: 12px;
}

/* ADD TO CART BUTTON */
.item form button {
    background: linear-gradient(135deg, #ff5722, #ff8a50);
    color: white;
    border: none;
    padding: 12px;
    border-radius: 12px;
    cursor: pointer;
    font-weight: 700;
    width: 100%;
    box-shadow: 0 6px 15px rgba(255,87,34,0.5);
    transition: 0.3s;
}

.item form button:hover {
    box-shadow: 0 10px 25px rgba(255,87,34,0.8);
}

/* ---------- EMPTY ---------- */
.empty {
    text-align: center;
    color: white;
    font-size: 22px;
    padding: 60px;
}
</style>

</head>

<body>

<%
    String username = (String) session.getAttribute("username");
%>

<!-- ========== NAVBAR ========== -->
<div class="navbar">
    <div class="nav-left">
        <div class="logo">🍔 FoodieHub</div>
        <a href="restaurants">Home</a>
        <a href="restaurants">Restaurants</a>
        <a href="help.jsp">Help</a>
    </div>

    <div class="nav-right">
        <a href="cartitem.jsp">🛒 Cart</a>

        <% if(username != null) { %>
            <span>Hello, <b><%= username %></b></span>
            <a href="logout" class="btn">Logout</a>
        <% } else { %>
            <a href="login.jsp" class="btn">Login</a>
        <% } %>
    </div>
</div>

<!-- ========== HEADER ========== -->
<div class="header">
    <h2>Menu</h2>
    <p>Select your favorite dishes</p>
</div>

<!-- ========== MENU ITEMS ========== -->
<div class="container">

<%
List<Menu> list = (List<Menu>) request.getAttribute("menuList");

if (list != null && !list.isEmpty()) {
    for (Menu m : list) {
%>
    <div class="item">
        <img src="<%= m.getImage() %>" alt="Food Image">

        <div class="item-content">
            <h3><%= m.getName() %></h3>
            <div class="price">₹ <%= m.getPrice() %></div>

            <!-- ✅ CORRECT ADD TO CART FORM -->
            <form action="cart" method="get">
			    <input type="hidden" name="action" value="add">
			    <input type="hidden" name="itemId" value="<%= m.getId() %>">
			    <input type="hidden" name="name" value="<%= m.getName() %>">
			    <input type="hidden" name="price" value="<%= m.getPrice() %>">
			    <button type="submit">Add to Cart</button>
			</form>

        </div>
    </div>
<%
    }
} else {
%>
    <div class="empty">No menu items available 😔</div>
<%
}
%>

</div>

</body>
</html>
