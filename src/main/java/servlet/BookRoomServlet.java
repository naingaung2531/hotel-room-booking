package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import util.DBConnection;

@WebServlet("/BookRoomServlet")
public class BookRoomServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            response.sendRedirect("UserLogin.jsp");
            return;
        }

        String roomIdStr = request.getParameter("roomId");
        String daysStr = request.getParameter("days");

        if (roomIdStr == null || daysStr == null) {
            response.sendRedirect("userHome.jsp?message=Invalid booking request!");
            return;
        }

        int roomId = Integer.parseInt(roomIdStr);
        int stayDays = Integer.parseInt(daysStr);

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            if (conn == null) {
                response.sendRedirect("userHome.jsp?message=Database connection failed!");
                return;
            }

            // Check if room is already booked
            ps = conn.prepareStatement("SELECT status, price FROM rooms WHERE id=?");
            ps.setInt(1, roomId);
            rs = ps.executeQuery();
            if (rs.next()) {
                String status = rs.getString("status");
                double pricePerDay = rs.getDouble("price");

                if ("Booked".equalsIgnoreCase(status)) {
                    response.sendRedirect("userHome.jsp?message=Room already booked!");
                    return;
                }

                double totalPrice = pricePerDay * stayDays;

                // Insert booking
                ps.close();
                String insertBooking = "INSERT INTO bookings (user_id, room_id, checkin_date, checkout_date, total_price) " +
                        "VALUES (?, ?, CURDATE(), DATE_ADD(CURDATE(), INTERVAL ? DAY), ?)";
                ps = conn.prepareStatement(insertBooking);
                ps.setInt(1, userId);
                ps.setInt(2, roomId);
                ps.setInt(3, stayDays);
                ps.setDouble(4, totalPrice);
                ps.executeUpdate();

                // Update room status to Booked
                ps.close();
                ps = conn.prepareStatement("UPDATE rooms SET status='Booked' WHERE id=?");
                ps.setInt(1, roomId);
                ps.executeUpdate();

                response.sendRedirect("userHome.jsp?message=Room booked successfully! Total Price: " + totalPrice);
            } else {
                response.sendRedirect("userHome.jsp?message=Room not found!");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("userHome.jsp?message=Error: " + e.getMessage());
        } finally {
            try { if (rs != null) rs.close(); } catch(Exception e) {}
            try { if (ps != null) ps.close(); } catch(Exception e) {}
            DBConnection.close(conn);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
