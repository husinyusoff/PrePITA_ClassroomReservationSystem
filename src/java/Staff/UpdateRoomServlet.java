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

//@WebServlet("/updateRoom")
public class UpdateRoomServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String originalRoomID = request.getParameter("originalRoomID");
        String roomID = request.getParameter("roomID");
        String roomName = request.getParameter("roomName");
        int level = Integer.parseInt(request.getParameter("level"));
        String roomType = request.getParameter("roomType");
        int capacity = Integer.parseInt(request.getParameter("capacity"));

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String sql = "UPDATE Rooms SET roomID = ?, roomName = ?, level = ?, roomType = ?, capacity = ? WHERE roomID = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, roomID);
            stmt.setString(2, roomName);
            stmt.setInt(3, level);
            stmt.setString(4, roomType);
            stmt.setInt(5, capacity);
            stmt.setString(6, originalRoomID);
            int rowsUpdated = stmt.executeUpdate();

            if (rowsUpdated > 0) {
                response.sendRedirect("manageRooms.jsp");
            } else {
                response.sendRedirect("editRoom.jsp?roomID=" + originalRoomID + "&error=database");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("editRoom.jsp?roomID=" + originalRoomID + "&error=database");
        }
    }
}
