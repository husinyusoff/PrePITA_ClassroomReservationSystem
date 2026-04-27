package Staff;

import All.DatabaseConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//@WebServlet("/deleteRoom")
public class DeleteRoomServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String roomID = request.getParameter("roomID");

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String sql = "SELECT * FROM Rooms WHERE roomID = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, roomID);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                request.setAttribute("roomID", rs.getString("roomID"));
                request.setAttribute("roomName", rs.getString("roomName"));
                request.setAttribute("level", rs.getInt("level"));
                request.setAttribute("roomType", rs.getString("roomType"));
                request.setAttribute("capacity", rs.getInt("capacity"));
                request.getRequestDispatcher("deleteRoom.jsp").forward(request, response);
            } else {
                response.sendRedirect("manageRooms.jsp?error=notfound");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manageRooms.jsp?error=database");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String roomID = request.getParameter("roomID");

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String sql = "DELETE FROM Rooms WHERE roomID = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, roomID);
            stmt.executeUpdate();

            response.sendRedirect("manageRooms.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manageRooms.jsp?error=database");
        }
    }
}
