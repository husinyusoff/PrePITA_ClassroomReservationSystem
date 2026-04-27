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

//@WebServlet("/editUser")
public class EditUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int userID = Integer.parseInt(request.getParameter("userID"));
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String fullName = request.getParameter("fullName");
        String icNumber = request.getParameter("icNumber");
        String phoneNumber = request.getParameter("phoneNumber");

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String sql = "UPDATE Users SET email = ?, username = ?, fullName = ?, icNumber = ?, phoneNumber = ? WHERE userID = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, email);
            stmt.setString(2, username);
            stmt.setString(3, fullName);
            stmt.setString(4, icNumber);
            stmt.setString(5, phoneNumber);
            stmt.setInt(6, userID);
            stmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        response.sendRedirect("manageUsers");
    }
}
