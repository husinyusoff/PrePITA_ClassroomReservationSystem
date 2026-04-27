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
import javax.servlet.http.HttpSession;

//@WebServlet("/createRoom")
public class CreateRoomServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//        HttpSession session = request.getSession(false);
//        if (session == null || session.getAttribute("staffID") == null) {
//            response.sendRedirect("staffLogin.jsp");
//            return;
//        }

        String roomID = request.getParameter("roomID");
        String roomName = request.getParameter("roomName");
        int level = Integer.parseInt(request.getParameter("level"));
        String roomType = request.getParameter("roomType");
        int capacity = Integer.parseInt(request.getParameter("capacity"));

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String sql = "INSERT INTO Rooms (roomID, roomName, level, roomType, capacity) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, roomID);
            stmt.setString(2, roomName);
            stmt.setInt(3, level);
            stmt.setString(4, roomType);
            stmt.setInt(5, capacity);
            stmt.executeUpdate();

            response.sendRedirect("manageRooms.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("newRoom.jsp?error=database");
        }
    }
}
