<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
*{
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Arial, sans-serif;
}

body {
    min-height: 100vh;
    background:
        linear-gradient(rgba(0,0,0,0.70), rgba(0,0,0,0.70)),
        url("image/img19.jpg");
    background-size: cover;
    background-position: center;
    display: flex;
    align-items: center;
    justify-content: center;
}

/* Card */
.login-box {
    width: 360px;
    background: #ffffff;
    padding: 30px 28px;
    border-radius: 14px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.35);
}

/* Title */
.login-box h2 {
    text-align: center;
    margin-bottom: 22px;
    color: #ff5722;
    font-size: 26px;
}

/* Inputs */
input {
    width: 100%;
    padding: 12px;
    margin: 10px 0;
    border-radius: 8px;
    border: 1px solid #ddd;
    font-size: 14px;
}

input:focus {
    outline: none;
    border-color: #ff5722;
}

/* Button */
button {
    width: 100%;
    padding: 12px;
    margin-top: 12px;
    background: #ff5722;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #e64a19;
}

/* Error */
.error {
    color: #e53935;
    text-align: center;
    margin-bottom: 12px;
    font-size: 14px;
}

/* Info */
.info {
    text-align: center;
    margin-top: 16px;
    font-size: 14px;
    color: #555;
}

/* Links */
.login-box a {
    display: block;
    text-align: center;
    margin-top: 8px;
    text-decoration: none;
    color: #ff5722;
    font-size: 14px;
}

.login-box a:hover {
    text-decoration: underline;
}
/* Card – Glass Effect */
.login-box {
    width: 360px;
    padding: 30px 28px;
    border-radius: 16px;

    /* Transparent glass background */
    background: rgba(255, 255, 255, 0.18);

    /* Frosted glass blur */
    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);

    /* Realistic depth shadow */
    box-shadow:
        0 20px 40px rgba(0, 0, 0, 0.35),
        0 8px 15px rgba(0, 0, 0, 0.25);

    /* Subtle border */
    border: 1px solid rgba(255, 255, 255, 0.25);
}



</style>
</head>

<body>

<div class="login-box">
    <h2>Welcome Back 🍽️</h2>

    <%-- Error message --%>
    <%
        String error = request.getParameter("error");
        String redirect = request.getParameter("redirect");
        if (error != null) {
    %>
        <div class="error"><%= error %></div>
    <% } %>

    <!-- 🔒 FORM LOGIC UNCHANGED -->
    <form action="login">

        <input type="text"
               name="username"
               placeholder="Username or Email"
               required>

        <input type="password"
               name="password"
               placeholder="Password"
               required>

        <%-- Keep redirect value after login --%>
        <%
            if (redirect != null && !redirect.isEmpty()) {
        %>
            <input type="hidden" name="redirect" value="<%= redirect %>">
        <% } %>

        <button type="submit">Login</button>
    </form>

    <div class="info">
        Use <b>username or email</b> to login
    </div>

    <a href="register">New user? Register here</a>
    <a href="restaurants">Go to the restaurants</a>
</div>

</body>
</html>
