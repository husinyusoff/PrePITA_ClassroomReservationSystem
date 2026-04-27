package User;

import org.json.JSONArray;
import org.json.JSONObject;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashSet;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import All.DatabaseConnection;

//@WebServlet("/fetchRoomDataServlet")
public class FetchRoomDataServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        Set<String> roomTypes = new HashSet<>();
        Set<String> levels = new HashSet<>();
        Set<String> capacities = new HashSet<>();

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String roomDataQuery = "SELECT DISTINCT roomType, level, capacity FROM Rooms";
            try (PreparedStatement stmt = conn.prepareStatement(roomDataQuery)) {
                ResultSet rs = stmt.executeQuery();
                while (rs.next()) {
                    roomTypes.add(rs.getString("roomType"));
                    levels.add(rs.getString("level"));
                    capacities.add(rs.getString("capacity"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        JSONObject jsonResponse = new JSONObject();
        jsonResponse.put("roomTypes", new JSONArray(roomTypes));
        jsonResponse.put("levels", new JSONArray(levels));
        jsonResponse.put("capacities", new JSONArray(capacities));

        response.getWriter().write(jsonResponse.toString());
    }
}
