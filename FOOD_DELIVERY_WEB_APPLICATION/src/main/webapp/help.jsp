<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Help & Support | FoodieHub</title>

<style>
body{
    font-family:'Segoe UI', Arial, sans-serif;
    background:
        linear-gradient(rgba(0,0,0,0.70), rgba(0,0,0,0.70)),
        url("image/main_restaurant_background.jpg");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
    min-height:100vh;
    margin:0;
    color:#fff;
}

/* ===== NAVBAR ===== */
.navbar{
    position:fixed;
    top:0;
    left:0;
    width:100%;
    padding:14px 40px;
    background:rgba(0,0,0,0.75);
    backdrop-filter:blur(14px);
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 6px 20px rgba(0,0,0,0.7);
    z-index:1000;
}

.logo{
    font-size:26px;
    font-weight:800;
    color:#ff784e;
}

.navbar a{
    color:#f1f1f1;
    text-decoration:none;
    margin-left:22px;
    font-weight:600;
}

.navbar a:hover{
    color:#ff784e;
}

/* ===== CONTENT ===== */
.container{
    max-width:850px;
    margin:130px auto 40px;
    padding:0 20px;
}

.card{
    background:rgba(0,0,0,0.65);
    backdrop-filter:blur(12px);
    padding:30px;
    border-radius:20px;
    box-shadow:0 12px 35px rgba(0,0,0,0.6);
}

h2{
    color:#ff784e;
    margin-bottom:20px;
}

h3{
    margin-top:25px;
    color:#ff8a50;
}

p, li{
    font-size:15px;
    line-height:1.7;
    color:#eee;
}

ul{
    padding-left:20px;
}

/* ===== CONTACT BOX ===== */
.contact{
    margin-top:30px;
    padding:20px;
    background:rgba(255,255,255,0.06);
    border-radius:14px;
}

.contact span{
    color:#ff784e;
    font-weight:700;
}
.contact a span{
    color:#ff784e;
    font-weight:700;
    cursor:pointer;
    text-decoration:underline;
}


</style>
</head>

<body>

<!-- ===== NAVBAR ===== -->
<div class="navbar">
    <div class="logo">🍔 FoodieHub</div>
    <div>
        <a href="restaurants">Home</a>
        <a href="orders">Orders</a>
        <a href="cartitem.jsp">Cart</a>
        <a href="help.jsp">Help</a>
    </div>
</div>

<!-- ===== HELP CONTENT ===== -->
<div class="container">
    <div class="card">
        <h2>Help & Support</h2>

        <p>Welcome to <b>FoodieHub</b> support. We’re here to help you with ordering,
           payments, and account-related issues.</p>

        <h3>🍕 How to place an order?</h3>
        <ul>
            <li>Browse restaurants and select your food items</li>
            <li>Add items to cart</li>
            <li>Proceed to checkout</li>
            <li>Confirm your order</li>
        </ul>

        <h3>💳 Payment Methods</h3>
        <p>Currently, we support <b>Cash on Delivery (COD)</b>.</p>

        <h3>📦 Order Issues</h3>
        <ul>
            <li>Wrong item delivered</li>
            <li>Order not confirmed</li>
            <li>Order status not updated</li>
        </ul>

        <h3>❌ Cancellation</h3>
        <p>Orders can be cancelled only before they are prepared by the restaurant.</p>

        <div class="contact">
            <p>📧 Email: <span>support@foodiehub.com</span></p>
            <p>📞 Phone: <a href="tel:+91 6374471139"><span>+91 6374471139</span></a></p>
            <p>🕒 Support Time: <span>10 AM – 8 PM</span></p>
        </div>
    </div>
</div>

</body>
</html>
