<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Success</title>
<style>
body{
    height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
    background:#121212;
    font-family:Segoe UI;
}
.box{
    background:#4CAF50;
    color:white;
    padding:30px 40px;
    border-radius:12px;
    font-size:18px;
    box-shadow:0 20px 40px rgba(0,0,0,.4);
}
</style>
</head>
<body>

<div class="box">
    ✅ Registration successful! Redirecting to login...
</div>

<script>
    setTimeout(()=>{
        window.location.href="login.jsp";
    },2500);
</script>

</body>
</html>
