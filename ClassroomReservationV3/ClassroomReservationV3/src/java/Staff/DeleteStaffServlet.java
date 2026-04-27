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

//@WebServlet("/deleteStaff")
public class DeleteStaffServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int staffID = Integer.parseInt(request.getParameter("staffID"));

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String sql = "DELETE FROM Staff WHERE staffID = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, staffID);
            stmt.executeUpdate();
            response.sendRedirect("manageStaff.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("deleteStaff.jsp?staffID=" + staffID + "&error=deleteFailed");
        }
    }
}
