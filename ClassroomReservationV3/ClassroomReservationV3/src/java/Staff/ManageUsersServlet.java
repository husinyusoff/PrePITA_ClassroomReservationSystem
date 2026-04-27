package Staff;

import All.DatabaseConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//@WebServlet("/manageUsers")
public class ManageUsersServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Map<String, String>> userList = new ArrayList<>();
        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String userQuery = "SELECT userID, email, username, fullName, icNumber, phoneNumber FROM Users";
            try (PreparedStatement stmt = conn.prepareStatement(userQuery)) {
                ResultSet rs = stmt.executeQuery();
                while (rs.next()) {
                    Map<String, String> user = new HashMap<>();
                    user.put("userID", rs.getString("userID"));
                    user.put("email", rs.getString("email"));
                    user.put("username", rs.getString("username"));
                    user.put("fullName", rs.getString("fullName"));
                    user.put("icNumber", rs.getString("icNumber"));
                    user.put("phoneNumber", rs.getString("phoneNumber"));
                    userList.add(user);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        request.setAttribute("userList", userList);
        request.getRequestDispatcher("manageUser.jsp").forward(request, response);
    }
}
