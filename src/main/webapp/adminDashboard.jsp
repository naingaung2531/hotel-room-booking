<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, util.DBConnection" %>
<%
    String adminUser = (String) session.getAttribute("adminUser");
    if(adminUser == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    String editId = request.getParameter("editId");
    String roomNo="", roomType="", imageFile="";
    double price = 0;
    if(editId != null && !editId.isEmpty()) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = DBConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM rooms WHERE id=?");
            ps.setInt(1, Integer.parseInt(editId));
            rs = ps.executeQuery();
            if(rs.next()) {
                roomNo = rs.getString("room_no");
                roomType = rs.getString("room_type");
                price = rs.getDouble("price");
                imageFile = rs.getString("image");
            }
        } catch(Exception e) { e.printStackTrace(); }
        finally {
            try { if(rs!=null) rs.close(); } catch(Exception e){}
            try { if(ps!=null) ps.close(); } catch(Exception e){}
            DBConnection.close(conn);
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard - Hotel Booking</title>
<style>
/* Full page background */
body {
    font-family: 'Segoe UI', sans-serif;
    margin: 0; padding: 0;
    background: url('images/dashboard-bg.jpg') no-repeat center center fixed;
    background-size: cover;
    color: #333;
}

/* Header */
header {
    background: rgba(0,0,0,0.8);
    color: #ffcc00;
    padding: 20px 40px;
    text-align: center;
    position: relative;
    box-shadow: 0 4px 8px rgba(0,0,0,0.5);
}
a.logout {
    position: absolute;
    right: 40px;
    top: 25px;
    color: #ffcc00;
    text-decoration: none;
    font-weight: bold;
}
a.logout:hover { text-decoration: underline; }

/* Container */
.container {
    width: 90%;
    margin: 30px auto;
    background: rgba(255,255,255,0.95);
    padding: 25px 30px;
    border-radius: 20px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.6);
}

/* Headings */
h2 {
    color: #333;
    border-bottom: 2px solid #ff5722;
    padding-bottom: 8px;
    margin-bottom: 20px;
    font-size: 24px;
}

/* Form inputs */
form input, form select {
    padding: 12px;
    margin: 8px 0;
    border-radius: 8px;
    border: 1px solid #ccc;
    width: calc(100% - 22px);
    font-size: 14px;
}
form input[type="file"] { padding: 6px; }

/* Button */
.btn {
    padding: 12px 20px;
    background: #ff5722;
    color: #fff;
    border: none;
    cursor: pointer;
    border-radius: 10px;
    margin-top: 15px;
    font-size: 15px;
    transition: 0.3s ease;
}
.btn:hover { background: #e64a19; }

/* Tables */
table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 30px;
}
th, td {
    padding: 12px;
    border: 1px solid #ddd;
    text-align: center;
}
th { background: #ff5722; color: #fff; font-size: 14px; }
td { font-size: 13px; }
img.room-img {
    width: 180px;
    height: 120px;
    object-fit: cover;
    border-radius: 8px;
}

/* Action links */
a.action-link {
    color: #ff5722;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}
a.action-link:hover { color: #e64a19; }
</style>
</head>
<body>
<header>
    <h1>Welcome, <%= adminUser %></h1>
    <a href="LogoutServlet" class="logout">Logout</a>
</header>

<div class="container">
<h2><%= (editId != null) ? "Edit Room" : "Add Room" %></h2>
<form action="RoomServlet" method="post" enctype="multipart/form-data">
    <input type="hidden" name="roomId" value="<%= (editId != null) ? editId : "" %>">
    Room No: <input type="text" name="room_no" value="<%= roomNo %>" required>
    Type: <input type="text" name="room_type" value="<%= roomType %>" required>
    Price: <input type="number" step="0.01" name="price" value="<%= price %>" required>
    Image: <input type="file" name="image">
    <% if(imageFile != null && !imageFile.isEmpty()) { %>
        <img src="uploads/<%= imageFile %>" class="room-img">
    <% } %>
    <button type="submit" class="btn"><%= (editId != null) ? "Update Room" : "Add Room" %></button>
</form>

<h2>All Rooms</h2>
<table>
<tr>
<th>ID</th><th>Room No</th><th>Type</th><th>Price</th><th>Image</th><th>Status</th><th>Action</th>
</tr>
<%
Connection conn = null; PreparedStatement ps = null; ResultSet rs = null;
try {
    conn = DBConnection.getConnection();
    ps = conn.prepareStatement("SELECT * FROM rooms");
    rs = ps.executeQuery();
    while(rs.next()) {
%>
<tr>
<td><%= rs.getInt("id") %></td>
<td><%= rs.getString("room_no") %></td>
<td><%= rs.getString("room_type") %></td>
<td>$<%= rs.getDouble("price") %></td>
<td>
<%
String img = rs.getString("image");
if(img != null && !img.isEmpty()){
%>
<img src="uploads/<%= img %>" class="room-img">
<% } %>
</td>
<td><%= rs.getString("status") %></td>
<td>
<a class="action-link" href="RoomServlet?action=edit&id=<%=rs.getInt("id")%>">Edit</a> |
<a class="action-link" href="RoomServlet?action=delete&id=<%=rs.getInt("id")%>">Delete</a>
</td>
</tr>
<% }
} catch(Exception e){ e.printStackTrace(); }
finally{
    try{ if(rs!=null) rs.close(); } catch(Exception e){}
    try{ if(ps!=null) ps.close(); } catch(Exception e){}
    DBConnection.close(conn);
}
%>
</table>

<h2>Booked Rooms</h2>
<table>
<tr>
<th>Booking ID</th><th>User Name</th><th>Email</th><th>Room No</th><th>Check-in</th><th>Check-out</th><th>Total Price</th>
</tr>
<%
conn = null; ps = null; rs = null;
try{
    conn = DBConnection.getConnection();
    String sql = "SELECT b.id, u.name, u.email, r.room_no, b.checkin_date, b.checkout_date, b.total_price " +
                 "FROM bookings b JOIN users u ON b.user_id=u.id " +
                 "JOIN rooms r ON b.room_id=r.id";
    ps = conn.prepareStatement(sql);
    rs = ps.executeQuery();
    while(rs.next()){
%>
<tr>
<td><%= rs.getInt("id") %></td>
<td><%= rs.getString("name") %></td>
<td><%= rs.getString("email") %></td>
<td><%= rs.getString("room_no") %></td>
<td><%= rs.getDate("checkin_date") %></td>
<td><%= rs.getDate("checkout_date") %></td>
<td>$<%= rs.getDouble("total_price") %></td>
</tr>
<% }
}catch(Exception e){ e.printStackTrace(); }
finally{
    try{ if(rs!=null) rs.close(); } catch(Exception e){}
    try{ if(ps!=null) ps.close(); } catch(Exception e){}
    DBConnection.close(conn);
}
%>
</table>
</div>
</body>
</html>
