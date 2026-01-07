<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.*, java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Checkout | FoodieHub</title>

<style>
/* ---------- GLOBAL ---------- */
body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background:
        linear-gradient(rgba(0,0,0,0.70), rgba(0,0,0,0.70)),
        url("image/main_restaurant_background.jpg");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
    min-height: 100vh;
    color: #fff;
    padding: 40px 0;
}

/* ---------- CARD ---------- */
.card {
    width: 600px;
    margin: 40px auto;
    background: rgba(0,0,0,0.65); /* dark glass effect */
    backdrop-filter: blur(14px);
    -webkit-backdrop-filter: blur(14px);
    padding: 30px;
    border-radius: 20px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.6);
}

/* ---------- HEADINGS ---------- */
h2 {
    margin-bottom: 25px;
    font-size: 32px;
    color: #ff784e;
}

/* ---------- USER DETAILS ---------- */
.card p {
    font-size: 16px;
    margin-bottom: 10px;
    color: #f1f1f1;
}

/* ---------- TABLE ---------- */
table {
    width: 100%;
    border-collapse: collapse;
    margin: 20px 0;
    background: rgba(255,255,255,0.05);
    backdrop-filter: blur(6px);
    -webkit-backdrop-filter: blur(6px);
    border-radius: 12px;
    overflow: hidden;
}

th, td {
    padding: 12px 15px;
    text-align: left;
    color: #fff;
}

th {
    background: rgba(255,255,255,0.1);
    font-weight: 700;
}

td {
    border-top: 1px solid rgba(255,255,255,0.1);
}

/* ---------- TOTAL ---------- */
.total {
    text-align: right;
    font-size: 20px;
    font-weight: 700;
    margin-top: 15px;
    color: #ff8a50;
}

/* ---------- BUTTON ---------- */
button {
    width: 100%;
    padding: 16px;
    background: linear-gradient(135deg, #ff5722, #ff8a50);
    color: #fff;
    border: none;
    border-radius: 30px;
    font-size: 18px;
    cursor: pointer;
    font-weight: 700;
    box-shadow: 0 6px 20px rgba(255,87,34,0.6);
    transition: 0.3s;
}

button:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 25px rgba(255,87,34,0.85);
}

/* ---------- EMPTY ---------- */
.empty {
    text-align: center;
    font-size: 20px;
    padding: 60px 20px;
    color: #fff;
    background: rgba(0,0,0,0.6);
    border-radius: 20px;
    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);
}
</style>
</head>

<body>

<%
Cart cart = (Cart) session.getAttribute("cart");
String username = (String) session.getAttribute("username");
double total = 0;
%>

<div class="card">
    <h2>Confirm Your Order</h2>

<%
if(cart == null || cart.getItems().isEmpty()){
%>
    <p class="empty">Your cart is empty 🛒</p>
<%
} else {
%>

    <!-- USER DETAILS -->
    <p><b>Name:</b> <%= (username != null) ? username : "Guest User" %></p>
    <p><b>Payment Mode:</b> Cash on Delivery</p>

    <!-- ORDER TABLE -->
    <table>
        <tr>
            <th>Item</th>
            <th>Qty</th>
            <th>Price</th>
            <th>Subtotal</th>
        </tr>
<%
for(CartItem item : cart.getItems().values()){
    total += item.getSubtotal();
%>
        <tr>
            <td><%= item.getName() %></td>
            <td><%= item.getQuantity() %></td>
            <td>₹ <%= item.getPrice() %></td>
            <td>₹ <%= item.getSubtotal() %></td>
        </tr>
<%
}
%>
    </table>

    <!-- GRAND TOTAL -->
    <div class="total">
        Grand Total: ₹ <%= String.format("%.2f", total) %>
    </div>

    <!-- PLACE ORDER BUTTON -->
    <br>
    <form action="orderconfirmation.jsp">
        <button type="submit">Place Order</button>
    </form>

<%
}
%>
</div>

</body>
</html>
