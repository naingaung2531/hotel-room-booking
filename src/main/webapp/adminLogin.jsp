<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login - Hotel Booking</title>
<style>
    /* Full-page background with overlay */
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: url('images/admin-bg.jpg') no-repeat center center fixed;
        background-size: cover;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        color: #fff;
    }

    /* Login container with soft shadow */
    .login-container {
        background: rgba(0, 0, 0, 0.75);
        padding: 50px 40px;
        border-radius: 20px;
        width: 360px;
        text-align: center;
        box-shadow: 0 8px 25px rgba(0,0,0,0.6);
        animation: fadeIn 1s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-30px);}
        to { opacity: 1; transform: translateY(0);}
    }

    h2 {
        margin-bottom: 25px;
        font-size: 28px;
        color: #ffcc00;
        text-shadow: 1px 1px 6px rgba(0,0,0,0.7);
    }

    /* Input fields styling */
    .input-field {
        width: 100%;
        padding: 14px;
        margin: 12px 0;
        border-radius: 10px;
        border: none;
        font-size: 15px;
        outline: none;
        transition: 0.3s;
    }

    .input-field:focus {
        box-shadow: 0 0 8px #ffcc00;
    }

    /* Buttons with gradient effect */
    .btn {
        width: 100%;
        padding: 14px;
        margin-top: 20px;
        background: linear-gradient(45deg, #ff5722, #ff8a50);
        color: #fff;
        border: none;
        border-radius: 10px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s ease, transform 0.2s ease;
        box-shadow: 0 4px 12px rgba(0,0,0,0.5);
    }

    .btn:hover {
        background: linear-gradient(45deg, #e64a19, #ff7043);
        transform: translateY(-3px);
        box-shadow: 0 6px 15px rgba(0,0,0,0.6);
    }

    /* Back link styling */
    .back-link {
        display: block;
        margin-top: 20px;
        color: #bbb;
        text-decoration: none;
        font-size: 14px;
        transition: 0.3s;
    }

    .back-link:hover {
        color: #fff;
        text-decoration: underline;
    }

    /* Error message styling */
    .error-message {
        color: #ff4444;
        margin-bottom: 15px;
        font-size: 14px;
        min-height: 18px;
    }
</style>
</head>
<body>
    <div class="login-container">
        <h2>Admin Login</h2>

        <!-- Display error message -->
        <div class="error-message">
            <%= request.getAttribute("errorMessage") == null ? "" : request.getAttribute("errorMessage") %>
        </div>

        <form action="AdminLoginServlet" method="post">
            <input type="text" name="username" placeholder="Username" class="input-field" required>
            <input type="password" name="password" placeholder="Password" class="input-field" required>
            <button type="submit" class="btn">Login</button>
        </form>

        <a href="index.jsp" class="back-link">← Back to Home</a>
    </div>
</body>
</html>
