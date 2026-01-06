package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import util.DBConnection;

@WebServlet("/UserRegisterServlet")
public class UserRegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String password = request.getParameter("password");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DBConnection.getConnection();

            // Check if email already exists
            ps = conn.prepareStatement("SELECT id FROM users WHERE email=?");
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                response.sendRedirect("UserRegister.jsp?msg=Email already exists!&type=error");
                return;
            }
            rs.close();
            ps.close();

            // Insert new user
            ps = conn.prepareStatement("INSERT INTO users (name,email,phone,address,password) VALUES (?,?,?,?,?)");
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, address);
            ps.setString(5, password);
            ps.executeUpdate();

            response.sendRedirect("UserLogin.jsp?msg=Registration successful! You can login now.&type=success");

        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("UserRegister.jsp?msg=Something went wrong!&type=error");
        } finally {
            try { if(ps!=null) ps.close(); } catch(Exception e) {}
            DBConnection.close(conn);
        }
    }
}
