<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hotel Room Booking System</title>
    <style>
        /* Full-page background with overlay */
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('images/hotel-bg.jpg') no-repeat center center fixed;
            background-size: cover;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #fff;
        }

        /* Overlay container for better readability */
        .container {
            background: rgba(0, 0, 0, 0.75);
            padding: 60px 40px;
            border-radius: 20px;
            text-align: center;
            max-width: 500px;
            width: 90%;
            box-shadow: 0 8px 20px rgba(0,0,0,0.6);
            animation: fadeIn 1s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-30px);}
            to { opacity: 1; transform: translateY(0);}
        }

        h1 {
            font-size: 36px;
            margin-bottom: 20px;
            color: #ffcc00;
            text-shadow: 2px 2px 8px rgba(0,0,0,0.7);
        }

        p {
            font-size: 18px;
            margin-bottom: 40px;
            color: #ddd;
        }

        /* Buttons */
        .btn {
            display: inline-block;
            margin: 12px;
            padding: 15px 35px;
            font-size: 18px;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            text-decoration: none;
            transition: 0.3s ease, transform 0.2s ease;
            color: #fff;
            box-shadow: 0 4px 12px rgba(0,0,0,0.5);
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 15px rgba(0,0,0,0.6);
        }

        .admin {
            background: linear-gradient(45deg, #ff5722, #ff8a50);
        }

        .user {
            background: linear-gradient(45deg, #2196f3, #64b5f6);
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Welcome to Hotel Room Booking</h1>
        <p>Please choose how you want to continue</p>
        
        <!-- Admin Login Button -->
        <a href="adminLogin.jsp" class="btn admin">Admin Login</a>
        
        <!-- User Registration/Login Button -->
        <a href="UserRegister.jsp" class="btn user">User</a>
    </div>
</body>
</html>
