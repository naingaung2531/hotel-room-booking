<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration - Hotel Booking</title>
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: url('images/user-bg.jpg') no-repeat center center fixed;
    background-size: cover;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    color: #fff;
}
.container {
    background: rgba(0,0,0,0.7);
    padding: 40px 30px;
    border-radius: 20px;
    width: 400px;
    text-align: center;
    box-shadow: 0 8px 25px rgba(0,0,0,0.6);
    animation: fadeIn 1s ease-in-out;
}
@keyframes fadeIn { from { opacity:0; transform:translateY(-30px); } to { opacity:1; transform:translateY(0); } }
h2 { font-size: 28px; margin-bottom: 25px; color: #ffcc00; text-shadow: 1px 1px 6px rgba(0,0,0,0.7);}
input { width: 100%; padding: 14px; margin: 10px 0; border-radius: 10px; border: none; font-size: 15px; outline: none; transition: 0.3s; }
input:focus { box-shadow: 0 0 8px #ffcc00; }
button {
    width: 100%; padding: 14px; margin-top: 20px;
    background: linear-gradient(45deg,#ff5722,#ff8a50); color:#fff;
    border:none; border-radius:10px; font-size:16px; cursor:pointer;
    transition:0.3s ease, transform 0.2s ease; box-shadow:0 4px 12px rgba(0,0,0,0.5);
}
button:hover { background: linear-gradient(45deg,#e64a19,#ff7043); transform:translateY(-3px); }
a { display:block; margin-top:15px; color:#ccc; text-decoration:none; }
a:hover { color:#fff; text-decoration:underline; }
.message { text-align:center; margin-bottom:15px; padding:10px; border-radius:5px; }
</style>
</head>
<body>
<div class="container">
    <h2>User Registration</h2>

    <%-- Show message if exists --%>
    <%
        String msg = request.getParameter("msg");
        String type = request.getParameter("type");
        if(msg != null){
    %>
    <div class="message" style="
        <% if("success".equals(type)){ %> background-color:#4CAF50; color:white; <% } 
           else if("error".equals(type)){ %> background-color:#f44336; color:white; <% } %>
    ">
        <%= msg %>
    </div>
    <% } %>

    <form action="UserRegisterServlet" method="post">
        <input type="text" name="name" placeholder="Name" required>
        <input type="email" name="email" placeholder="Email" required>
        <input type="text" name="phone" placeholder="Phone" required>
        <input type="text" name="address" placeholder="Address" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Register</button>
    </form>

    <div class="login-text">
        Already have an account? <a href="UserLogin.jsp">Login here</a>
    </div>
    <a href="index.jsp">← Back to Home</a>
</div>
</body>
</html>
