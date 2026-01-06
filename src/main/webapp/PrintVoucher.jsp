<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, util.DBConnection" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect("UserLogin.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    int bookingId = 0;
    String userName = "", email = "", phone = "", address = "";
    String roomNo = "", roomType = "", roomImage = "";
    double totalPrice = 0;
    Date checkin = null, checkout = null;

    try {
        conn = DBConnection.getConnection();
        String sql = "SELECT b.id, u.name, u.email, u.phone, u.address, " +
                     "r.room_no, r.room_type, r.image, b.checkin_date, b.checkout_date, b.total_price " +
                     "FROM bookings b " +
                     "JOIN users u ON b.user_id = u.id " +
                     "JOIN rooms r ON b.room_id = r.id " +
                     "WHERE b.user_id=? ORDER BY b.id DESC LIMIT 1";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, userId);
        rs = ps.executeQuery();
        if(rs.next()) {
            bookingId = rs.getInt("id");
            userName = rs.getString("name");
            email = rs.getString("email");
            phone = rs.getString("phone");
            address = rs.getString("address");
            roomNo = rs.getString("room_no");
            roomType = rs.getString("room_type");
            roomImage = rs.getString("image");
            checkin = rs.getDate("checkin_date");
            checkout = rs.getDate("checkout_date");
            totalPrice = rs.getDouble("total_price");
        } else {
            response.sendRedirect("userHome.jsp?message=No booking found!");
            return;
        }
    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        try{ if(rs!=null) rs.close(); } catch(Exception e){}
        try{ if(ps!=null) ps.close(); } catch(Exception e){}
        DBConnection.close(conn);
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Booking Voucher</title>
<style>
body { font-family: Arial; background:#f2f2f2; }
.container { width:600px; margin:50px auto; padding:30px; background:#fff; border-radius:10px; }
h2 { text-align:center; color:#ff5722; margin-bottom:20px; }
.room-img { width:100%; max-height:300px; object-fit:cover; border-radius:5px; margin-bottom:20px; }
table { width:100%; border-collapse:collapse; margin-top:10px; }
th, td { padding:10px; border:1px solid #ddd; text-align:left; }
th { background:#ffcc00; color:#000; width:35%; }
.print-btn { margin-top:20px; padding:10px 15px; background:#ff5722; color:#fff; border:none; border-radius:5px; cursor:pointer; }
.print-btn:hover { background:#e64a19; }
a.back { display:block; margin-top:15px; text-decoration:none; color:#333; }
a.back:hover { text-decoration:underline; }
</style>
</head>
<body>
<div class="container">
    <h2>Booking Voucher</h2>
    <% if(roomImage != null && !roomImage.isEmpty()) { %>
        <img src="uploads/<%= roomImage %>" class="room-img">
    <% } %>
    <table>
        <tr><th>Booking ID</th><td><%= bookingId %></td></tr>
        <tr><th>Name</th><td><%= userName %></td></tr>
        <tr><th>Email</th><td><%= email %></td></tr>
        <tr><th>Phone</th><td><%= phone %></td></tr>
        <tr><th>Address</th><td><%= address %></td></tr>
        <tr><th>Room No</th><td><%= roomNo %></td></tr>
        <tr><th>Room Type</th><td><%= roomType %></td></tr>
        <tr><th>Check-in Date</th><td><%= checkin %></td></tr>
        <tr><th>Check-out Date</th><td><%= checkout %></td></tr>
        <tr><th>Total Price</th><td>$<%= totalPrice %></td></tr>
    </table>
    <button class="print-btn" onclick="window.print()">Print Voucher</button>
    <a href="userHome.jsp" class="back">← Back to Home</a>
</div>
</body>
</html>
