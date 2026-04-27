package Staff;

import All.DatabaseConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//@WebServlet("/staffRegister")
public class StaffRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullName");
        String icNumber = request.getParameter("icNumber");
        String phoneNumber = request.getParameter("phoneNumber");
        String role = request.getParameter("role");

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String sql = "INSERT INTO Staff (email, username, password, fullName, icNumber, phoneNumber, role) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, email);
            stmt.setString(2, username);
            stmt.setString(3, password); // Ideally hash the password here
            stmt.setString(4, fullName);
            stmt.setString(5, icNumber);
            stmt.setString(6, phoneNumber);
            stmt.setString(7, role);
            stmt.executeUpdate();

            
            response.sendRedirect("manageStaff.jsp");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
