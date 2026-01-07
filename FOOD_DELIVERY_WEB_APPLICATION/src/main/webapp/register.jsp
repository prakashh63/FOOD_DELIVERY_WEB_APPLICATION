<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register | FoodieHub</title>

<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap');

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins', sans-serif;
}

/* 🌆 Background */
body{
    min-height:100vh;
    background:
        linear-gradient(135deg, rgba(0,0,0,0.65), rgba(0,0,0,0.45)),
        url("image/img12.jpg");   /* your image */
    background-size:cover;
    background-position:center;
    display:flex;
    align-items:center;
    justify-content:center;
}

/* 🧊 Glass Card */
.card{
    width:380px;
    padding:34px 30px;
    border-radius:20px;
    background:rgba(255,255,255,0.18);
    backdrop-filter:blur(14px);
    -webkit-backdrop-filter:blur(14px);
    border:1px solid rgba(255,255,255,0.28);
    box-shadow:
        0 25px 60px rgba(0,0,0,0.45),
        inset 0 1px 1px rgba(255,255,255,0.3);
    animation:fadeUp 0.8s ease;
}

/* 🎬 Entry animation */
@keyframes fadeUp{
    from{opacity:0; transform:translateY(30px);}
    to{opacity:1; transform:translateY(0);}
}

/* Heading */
.card h2{
    text-align:center;
    color:#fff;
    margin-bottom:26px;
    font-weight:600;
    letter-spacing:0.5px;
}

/* Inputs */
.card input{
    width:100%;
    padding:14px;
    margin-top:14px;
    border-radius:10px;
    border:none;
    font-size:14px;
    background:rgba(255,255,255,0.9);
    transition:0.3s;
}

.card input::placeholder{
    color:#777;
}

.card input:focus{
    outline:none;
    transform:scale(1.02);
    box-shadow:0 0 0 2px #ff5722;
}

/* ❌ Email Error */
.error-msg{
    color:#ffb3b3;
    font-size:13px;
    margin-top:6px;
    display:none;
}

/* 🔥 Button */
.card button{
    width:100%;
    padding:14px;
    margin-top:22px;
    background:linear-gradient(135deg,#ff5722,#ff784e);
    color:white;
    border:none;
    border-radius:12px;
    font-size:16px;
    font-weight:500;
    cursor:pointer;
    transition:0.3s;
}

.card button:hover{
    transform:translateY(-2px);
    box-shadow:0 12px 25px rgba(255,87,34,0.45);
}

/* Links */
.card a{
    display:block;
    text-align:center;
    margin-top:22px;
    color:#ffd2c4;
    text-decoration:none;
    font-size:14px;
}

.card a:hover{
    text-decoration:underline;
}

/* ✅ Success Alert */
.success-box{
    position:fixed;
    top:25px;
    right:25px;
    background:linear-gradient(135deg,#4CAF50,#43a047);
    color:white;
    padding:18px 26px;
    border-radius:14px;
    font-size:15px;
    box-shadow:0 20px 40px rgba(0,0,0,0.45);
    animation:slideIn 0.6s ease;
    z-index:999;
}

@keyframes slideIn{
    from{opacity:0; transform:translateX(120px);}
    to{opacity:1; transform:translateX(0);}
}
</style>

<script>
function validateForm(){
    let email=document.getElementById("email").value;
    let error=document.getElementById("emailError");
    let pattern=/^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if(!pattern.test(email)){
        error.style.display="block";
        error.innerText="❌ Please enter a valid email address";
        return false;
    }
    error.style.display="none";
    return true;
}
</script>
</head>

<body>

<%
    if ("true".equals(request.getParameter("success"))) {
%>
    <div class="success-box">
        ✅ Registration successful! Redirecting to login...
    </div>
    <script>
        setTimeout(()=>window.location.href="login.jsp",2500);
    </script>
<%
    }
%>

<div class="card">
    <h2>Create Account 🍕</h2>

    <!-- 🔒 LOGIC UNCHANGED -->
    <form action="register"  onsubmit="return validateForm()">

        <input type="text" name="username" placeholder="Username" required>

        <input type="text" id="email" name="email" placeholder="Email address" required>
        <div id="emailError" class="error-msg"></div>

        <input type="password" name="password" placeholder="Password" required>

        <button type="submit">Register</button>
    </form>

    <a href="login.jsp">Already have an account? Login</a>
</div>

</body>
</html>
