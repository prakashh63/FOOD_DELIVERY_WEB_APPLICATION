<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Confirmed | FoodieHub</title>

<style>
/* ---------- GLOBAL ---------- */
body{
    font-family:'Segoe UI', Arial;
    background:
        linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)),
        url("image/main_restaurant_background.jpg");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
    overflow:hidden;
    min-height:100vh;
    margin:0;
    color:#fff;
}

/* ---------- CARD ---------- */
.card{
    background: rgba(0,0,0,0.65);
    backdrop-filter: blur(14px);
    -webkit-backdrop-filter: blur(14px);
    width: 480px;
    margin: 120px auto;
    padding: 35px;
    border-radius: 20px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.6);
    text-align: center;
}

/* ---------- HEADINGS ---------- */
h1{
    color:#ff784e;
    margin-bottom: 20px;
}

p{
    font-size:16px;
    margin:8px 0;
    color:#f1f1f1;
}

.username{
    font-weight:600;
    color:#ff5722;
}

/* ---------- BUTTONS ---------- */
.card a{
    display:inline-block;
    margin:15px 10px 0 10px;
    padding:12px 28px;
    background: linear-gradient(135deg, #ff5722, #ff8a50);
    color:white;
    text-decoration:none;
    border-radius:30px;
    font-size:16px;
    font-weight:700;
    box-shadow:0 6px 18px rgba(255,87,34,0.6);
    transition:0.3s;
}

.card a:hover{
    transform: translateY(-2px);
    box-shadow:0 10px 25px rgba(255,87,34,0.85);
}

/* ---------- BALLOONS ---------- */
.balloon{
    position:absolute;
    bottom:-150px;
    width:60px;
    height:80px;
    border-radius:50%;
    animation:floatUp 8s infinite ease-in;
}
.balloon::after{
    content:'';
    position:absolute;
    width:2px;
    height:40px;
    background:#555;
    bottom:-40px;
    left:50%;
}
.balloon.red{background:#ff5252;left:10%;}
.balloon.blue{background:#42a5f5;left:30%;animation-delay:2s;}
.balloon.green{background:#66bb6a;left:50%;animation-delay:4s;}
.balloon.yellow{background:#ffca28;left:70%;animation-delay:1s;}
.balloon.pink{background:#ec407a;left:90%;animation-delay:3s;}

@keyframes floatUp{
    0%{transform:translateY(0);}
    100%{transform:translateY(-120vh);}
}

/* ---------- CONFETTI ---------- */
.confetti{
    position:absolute;
    width:10px;
    height:10px;
    animation:fall 4s linear infinite;
}
@keyframes fall{
    0%{transform:translateY(-10px) rotate(0deg);}
    100%{transform:translateY(100vh) rotate(360deg);}
}
</style>
</head>

<body>

<%
String username = (String) session.getAttribute("username");
Double orderTotal = (Double) session.getAttribute("orderTotal");
%>

<!-- 🎈 BALLOONS -->
<div class="balloon red"></div>
<div class="balloon blue"></div>
<div class="balloon green"></div>
<div class="balloon yellow"></div>
<div class="balloon pink"></div>

<!-- 🎊 CONFETTI -->
<script>
for(let i=0;i<40;i++){
    let c=document.createElement("div");
    c.className="confetti";
    c.style.left=Math.random()*100+"vw";
    c.style.background=
        ["#ff5252","#42a5f5","#66bb6a","#ffca28","#ab47bc"]
        [Math.floor(Math.random()*5)];
    c.style.animationDuration=(Math.random()*3+2)+"s";
    document.body.appendChild(c);
}
</script>

<!-- CARD -->
<div class="card">
    <h1>🎉 Order Placed Successfully!</h1>

    <p>
        Thank you
        <span class="username">
            <%= (username != null) ? username : "Guest" %>
        </span>
        for ordering with <b>FoodieHub</b>
    </p>

    <p>Your delicious food is being prepared 🍔🍕</p>

    <% if(orderTotal != null){ %>
        <p class="total">Total: ₹ <%= String.format("%.2f", orderTotal) %></p>
    <% } %>

    <a href="restaurants">Order Again</a>
    <a href="orders">View Order History</a>
</div>

</body>
</html>
