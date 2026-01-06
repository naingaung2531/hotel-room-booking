package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.sql.*;
import util.DBConnection;

@WebServlet("/RoomServlet")
@MultipartConfig(fileSizeThreshold = 1024*1024*2,  // 2MB
                 maxFileSize = 1024*1024*10,       // 10MB
                 maxRequestSize = 1024*1024*50)    // 50MB
public class RoomServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String roomNo = request.getParameter("room_no");
        String roomType = request.getParameter("room_type");
        double price = Double.parseDouble(request.getParameter("price"));
        String roomId = request.getParameter("roomId");

        Part filePart = request.getPart("image");
        String fileName = null;

        if(filePart != null && filePart.getSize() > 0) {
            fileName = new File(filePart.getSubmittedFileName()).getName();
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if(!uploadDir.exists()) uploadDir.mkdir();
            filePart.write(uploadPath + File.separator + fileName);
        }

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DBConnection.getConnection();

            if(roomId == null || roomId.isEmpty()) {
                // Add new room
                String sql = "INSERT INTO rooms (room_no, room_type, price, image, status) VALUES (?,?,?,?,?)";
                ps = conn.prepareStatement(sql);
                ps.setString(1, roomNo);
                ps.setString(2, roomType);
                ps.setDouble(3, price);
                ps.setString(4, fileName);
                ps.setString(5, "Available");
                ps.executeUpdate();
            } else {
                // Update existing room
                String sql;
                if(fileName != null) {
                    sql = "UPDATE rooms SET room_no=?, room_type=?, price=?, image=? WHERE id=?";
                    ps = conn.prepareStatement(sql);
                    ps.setString(1, roomNo);
                    ps.setString(2, roomType);
                    ps.setDouble(3, price);
                    ps.setString(4, fileName);
                    ps.setInt(5, Integer.parseInt(roomId));
                } else {
                    sql = "UPDATE rooms SET room_no=?, room_type=?, price=? WHERE id=?";
                    ps = conn.prepareStatement(sql);
                    ps.setString(1, roomNo);
                    ps.setString(2, roomType);
                    ps.setDouble(3, price);
                    ps.setInt(4, Integer.parseInt(roomId));
                }
                ps.executeUpdate();
            }

            response.sendRedirect("adminDashboard.jsp");

        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } finally {
            try { if(ps!=null) ps.close(); } catch(Exception e) {}
            DBConnection.close(conn);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String id = request.getParameter("id");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DBConnection.getConnection();

            if("delete".equals(action) && id != null) {
                ps = conn.prepareStatement("DELETE FROM rooms WHERE id=?");
                ps.setInt(1, Integer.parseInt(id));
                ps.executeUpdate();
            } else if("edit".equals(action) && id != null) {
                response.sendRedirect("adminDashboard.jsp?editId=" + id);
                return;
            }

            response.sendRedirect("adminDashboard.jsp");

        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } finally {
            try { if(ps!=null) ps.close(); } catch(Exception e) {}
            DBConnection.close(conn);
        }
    }
}
