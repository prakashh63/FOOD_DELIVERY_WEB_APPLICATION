<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, com.tap.model.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Orders | FoodieHub</title>

<style>
/* ===== RESET ===== */
*{
    box-sizing: border-box;
}

/* ===== BODY ===== */
body{
    font-family:'Segoe UI',sans-serif;
    background:
        linear-gradient(rgba(0,0,0,0.70), rgba(0,0,0,0.70)),
        url("image/main_restaurant_background.jpg");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
    min-height:100vh;
    margin:0;
    color:#fff;
    padding-top:90px;   /* exact navbar height */
    overflow-x:hidden;
}

/* ===== NAVBAR ===== */
.navbar{
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:70px;

    background: rgba(0,0,0,0.8);
    backdrop-filter: blur(12px);

    display:flex;
    align-items:center;
    justify-content:space-between;

    padding:0 24px;
    z-index:1000;
}

/* NAV SECTIONS */
.nav-left,
.nav-right{
    display:flex;
    align-items:center;
    gap:18px;
    white-space:nowrap;
}

.logo{
    font-size:24px;
    font-weight:800;
    color:#ff784e;
}

.nav-left a,
.nav-right a,
.nav-right span{
    text-decoration:none;
    color:#f1f1f1;
    font-size:14px;
    font-weight:600;
}

.nav-left a:hover,
.nav-right a:hover{
    color:#ff784e;
}

/* ===== CONTAINER ===== */
.container{
    max-width:760px;
    margin:0 auto;
    padding:0 12px;
}

/* ===== CARD ===== */
.card{
    background: rgba(0,0,0,0.65);
    border-radius:14px;
    padding:14px 16px;
    margin-bottom:14px;
    box-shadow:0 6px 18px rgba(0,0,0,0.55);
}

/* ===== HEADER ===== */
.header{
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.header h3{
    font-size:15px;
    margin:0;
    color:#ff784e;
}
.btn {
    background: linear-gradient(135deg, #ff5722, #ff8a50);
    color: white !important;
    padding: 8px 15px;
    border-radius: 20px;
    font-weight: 700;
    box-shadow: 0 6px 18px rgba(255,87,34,0.6);
    transition: 0.3s;
}
/* ===== STATUS ===== */
.status{
    font-size:10px;
    padding:3px 8px;
    border-radius:10px;
    font-weight:600;
}
.status-delivered{background:#4caf50;}
.status-pending{background:#ff9800;}
.status-cancelled{background:#f44336;}

/* ===== DATE ===== */
.date{
    font-size:11px;
    color:#ccc;
    margin:4px 0 8px;
}

/* ===== ITEMS ===== */
.item{
    display:flex;
    justify-content:space-between;
    font-size:13px;
    padding:4px 0;
    border-bottom:1px dashed rgba(255,255,255,0.15);
}
.item:last-child{border:none;}

/* ===== TOTAL ===== */
.total{
    text-align:right;
    font-size:13px;
    font-weight:600;
    margin-top:6px;
    color:#ff784e;
}

/* ===== REORDER BUTTON (SMALL) ===== */
.reorder{
    display:inline-block;
    margin-top:6px;
    padding:4px 10px;
    font-size:11px;
    font-weight:600;

    background:#ff5722;
    color:#fff;
    border-radius:14px;
    text-decoration:none;

    box-shadow:none;
}

.reorder:hover{
    background:#ff784e;
}
</style>
</head>

<body>

<%
    String username = (String) session.getAttribute("username");
%>

<!-- ===== NAVBAR ===== -->
<div class="navbar">
    <div class="nav-left">
        <div class="logo">🍔 FoodieHub</div>
        <a href="restaurants">Home</a>
        <a href="restaurants">Restaurants</a>
        <a href="orders">Orders</a>
        <a href="help.jsp">Help</a>
    </div>

    <div class="nav-right">
        <a href="cartitem.jsp">🛒 Cart</a>

        <% if(username != null){ %>
            <span>Hello, <b><%= username %></b></span>
            <a href="logout" class="btn">Logout</a>
        <% } else { %>
            <a href="login.jsp">Login</a>
        <% } %>
    </div>
</div>

<!-- ===== CONTENT ===== -->
<div class="container">
    <h2 style="text-align:center;color:#ff784e;margin-bottom:16px;">
        🧾 My Orders
    </h2>

<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");

    if(orders == null || orders.isEmpty()){
%>
    <div class="card" style="text-align:center;">
        <p>No orders yet 😕</p>
        <a href="restaurants" class="reorder">Order Now</a>
    </div>
<%
    } else {
        for(Order o : orders){
%>

    <div class="card">
        <div class="header">
        	<h3>Order Details</h3>
            <h5>Order No : <%= o.getId() %></h5>
            <span class="status status-<%= o.getStatus().toLowerCase() %>">
                <%= o.getStatus() %>
            </span>
        </div>

        <div class="date"><%= o.getOrderDate() %></div>

        <% for(OrderItem item : o.getItems()){ %>
            <div class="item">
                <span><%= item.getMenuName() %> × <%= item.getQuantity() %></span>
                <span>₹ <%= item.getItemTotal() %></span>
            </div>
        <% } %>

        <div class="total">
            Total ₹ <%= o.getTotal() %>
        </div>

        <a class="reorder" href="cartitem.jsp?reorder=<%= o.getId() %>">
            Reorder
        </a>
    </div>

<%
        }
    }
%>

</div>

</body>
</html>
