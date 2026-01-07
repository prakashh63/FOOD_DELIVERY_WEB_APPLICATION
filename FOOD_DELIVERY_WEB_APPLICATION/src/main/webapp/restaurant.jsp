<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.tap.model.Restaurant" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FoodieHub | Restaurants</title>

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

.cart {
    font-size: 20px;
}

/* ---------- BUTTON ---------- */
.btn {
    background: linear-gradient(135deg, #ff5722, #ff8a50);
    color: white !important;
    padding:5px 10px;
    font-size:15px;
    border-radius: 20px;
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
    padding: 90px 20px 40px;
    color: #ffffff;
}

.header h2 {
    font-size: 42px;
    font-weight: 800;
}

.header p {
    font-size: 18px;
    opacity: 0.9;
}

/* ---------- GRID ---------- */
.container {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    gap: 30px;
    padding: 40px 70px 80px;
}

/* ---------- CARD LINK ---------- */
.card-link {
    text-decoration: none;
    color: inherit;
    display: block;
}

/* ---------- CARD ---------- */
.card {
    background: rgba(255,255,255,0.97);
    border-radius: 20px;
    overflow: hidden;
    transition: transform 0.4s ease, box-shadow 0.4s ease;
}

.card:hover {
    transform: translateY(-10px);
    box-shadow:
        0 22px 45px rgba(0,0,0,0.65),
        inset 0 1px 0 rgba(255,255,255,0.7);
}

/* IMAGE */
.card img {
    width: 100%;
    height: 180px;
    object-fit: cover;
    filter: contrast(1.05) saturate(1.1);
    transition: transform 0.4s ease;
}

.card:hover img {
    transform: scale(1.08);
}

/* CONTENT */
.card-content {
    padding: 18px;
}

.card h3 {
    color: #ff5722;
    font-size: 22px;
    font-weight: 700;
}

.card p {
    color: #555;
    font-size: 15px;
    margin: 6px 0;
}

.rating {
    font-size: 14px;
    color: #444;
    font-weight: 600;
}

/* VIEW MENU BUTTON */
.view-menu-btn {
    margin-top: 14px;
    padding: 12px;
    text-align: center;
    background: linear-gradient(135deg, #ff5722, #ff8a50);
    color: white;
    border-radius: 12px;
    font-weight: 700;
    box-shadow: 0 6px 15px rgba(255,87,34,0.5);
    transition: 0.3s;
}

.card:hover .view-menu-btn {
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
        <a href="orders">Orders</a>
        <a href="help.jsp">Help</a>
    </div>

    <div class="nav-right">
        <a href="cartitem.jsp" class="cart">🛒 Cart</a>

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
    <h2>Restaurants Near You</h2>
    <p>Order delicious food from top restaurants</p>
</div>

<!-- ========== RESTAURANT LIST ========== -->
<div class="container">

<%
List<Restaurant> list = (List<Restaurant>) request.getAttribute("restaurants");

if(list != null && !list.isEmpty()) {
    for(Restaurant r : list) {
%>
    <a href="menu?restaurantId=<%= r.getId() %>" class="card-link">
        <div class="card">
            <img src="<%= r.getImage() %>" alt="Restaurant Image">

            <div class="card-content">
                <h3><%= r.getName() %></h3>
                <p><%= r.getLocation() %></p>
                <p><%= r.getDescription() %></p>
                
                
                <div class="rating">⭐ <%= r.getRating() %></div>
						
                <div class="view-menu-btn">View Menu</div>
            </div>
        </div>
    </a>
<%
    }
} else {
%>
    <div class="empty">No restaurants available 😔</div>
<% } %>

</div>

</body>
</html>
