<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, util.DBConnection" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    String userName = (String) session.getAttribute("userName");

    if(userId == null) {
        response.sendRedirect("UserLogin.jsp");
        return;
    }

    String message = request.getParameter("message");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Home - Hotel Booking</title>
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: url('images/userhome-bg.jpg') no-repeat center center fixed;
        background-size: cover;
        color: #fff;
    }

    header {
        background: rgba(0,0,0,0.7);
        padding: 15px;
        text-align: center;
        font-size: 24px;
        font-weight: bold;
        position: sticky;
        top: 0;
        z-index: 1000;
    }

    a.logout {
        float: right;
        color: #ffcc00;
        text-decoration: none;
        font-weight: bold;
        margin-right: 20px;
    }
    a.logout:hover { text-decoration: underline; }

    .container {
        width: 95%;
        margin: 20px auto;
        display: flex;
        flex-wrap: wrap;
        gap: 20px;
        justify-content: center;
    }

    .alert {
        width: 100%;
        color: #ff4444;
        text-align: center;
        margin-bottom: 15px;
        font-weight: bold;
    }

    .room-card {
        background: rgba(0,0,0,0.7);
        width: 280px;
        border-radius: 15px;
        overflow: hidden;
        box-shadow: 0 8px 20px rgba(0,0,0,0.6);
        transition: transform 0.3s, box-shadow 0.3s;
    }
    .room-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 12px 25px rgba(0,0,0,0.8);
    }

    .room-card img {
        width: 100%;
        height: 180px;
        object-fit: cover;
    }

    .room-info {
        padding: 15px;
        text-align: center;
    }

    .room-info h3 {
        margin: 5px 0;
        color: #ffcc00;
    }

    .room-info p {
        margin: 5px 0;
        font-size: 14px;
    }

    .room-info button {
        padding: 10px 15px;
        margin: 5px;
        background: linear-gradient(45deg,#ff5722,#e64a19);
        border: none;
        color: #fff;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s ease, transform 0.2s ease;
    }
    .room-info button:hover {
        transform: translateY(-3px);
        background: linear-gradient(45deg,#e64a19,#d84315);
    }

    .room-info span {
        display: inline-block;
        margin: 5px;
        padding: 8px 12px;
        background: #777;
        border-radius: 8px;
    }
</style>

<script>
function confirmBooking(roomId) {
    let days = prompt("Enter number of stay days:");
    if(days != null && days > 0){
        window.location.href = "BookRoomServlet?roomId=" + roomId + "&days=" + days;
    } else {
        alert("Invalid stay days!");
    }
}
</script>
</head>
<body>
<header>
    Welcome, <%= userName %>
    <a href="LogoutServlet" class="logout">Logout</a>
</header>

<div class="container">
<% if(message != null) { %>
    <div class="alert"><%= message %></div>
<% } %>

<%
Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;
try{
    conn = DBConnection.getConnection();
    ps = conn.prepareStatement("SELECT * FROM rooms");
    rs = ps.executeQuery();
    while(rs.next()){
        int roomId = rs.getInt("id");
        String status = rs.getString("status");

        // Check if this room is booked by current user
        PreparedStatement psCheck = conn.prepareStatement("SELECT id FROM bookings WHERE room_id=? AND user_id=?");
        psCheck.setInt(1, roomId);
        psCheck.setInt(2, userId);
        ResultSet rsCheck = psCheck.executeQuery();
        boolean bookedByUser = rsCheck.next();
        rsCheck.close();
        psCheck.close();

        String img = rs.getString("image");
%>
    <div class="room-card">
        <% if(img != null && !img.isEmpty()){ %>
            <img src="uploads/<%= img %>" alt="Room Image">
        <% } %>
        <div class="room-info">
            <h3>Room <%= rs.getString("room_no") %></h3>
            <p>Type: <%= rs.getString("room_type") %></p>
            <p>Price/Day: $<%= rs.getDouble("price") %></p>
            <% if("Available".equalsIgnoreCase(status)){ %>
                <button onclick="confirmBooking(<%= roomId %>)">Book Now</button>
            <% } else if(bookedByUser){ %>
                <span>Booked by you</span>
                <form action="PrintVoucher.jsp" method="get" style="display:inline;">
                    <button type="submit">View Voucher</button>
                </form>
            <% } else { %>
                <span>Booked</span>
            <% } %>
        </div>
    </div>
<% 
    }
}catch(Exception e){ e.printStackTrace(); }
finally{
    try{ if(rs!=null) rs.close(); } catch(Exception e){}
    try{ if(ps!=null) ps.close(); } catch(Exception e){}
    DBConnection.close(conn);
}
%>
</div>
</body>
</html>
