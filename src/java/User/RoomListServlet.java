package User;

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

//@WebServlet("/roomList")
public class RoomListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ResultSet rs = null;
        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String sql = "SELECT * FROM Rooms";
            PreparedStatement stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();
            
            // Check if result set is empty
            if (!rs.isBeforeFirst()) {
                System.out.println("No rooms found.");
                request.setAttribute("rooms", null);
            } else {
                request.setAttribute("rooms", rs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.getRequestDispatcher("listOfRooms.jsp").forward(request, response);
    }
}
