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

//@WebServlet("/updateStaff")
public class UpdateStaffServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int staffID = Integer.parseInt(request.getParameter("staffID"));
        String username = request.getParameter("username");
        String fullName = request.getParameter("fullName");
        String icNumber = request.getParameter("icNumber");
        String phoneNumber = request.getParameter("phoneNumber");
        String role = request.getParameter("role");

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String sql = "UPDATE Staff SET username = ?, fullName = ?, icNumber = ?, phoneNumber = ?, role = ? WHERE staffID = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, username);
            stmt.setString(2, fullName);
            stmt.setString(3, icNumber);
            stmt.setString(4, phoneNumber);
            stmt.setString(5, role);
            stmt.setInt(6, staffID);
            stmt.executeUpdate();
            response.sendRedirect("manageStaff.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("editStaff.jsp?staffID=" + staffID + "&error=updateFailed");
        }
    }
}
