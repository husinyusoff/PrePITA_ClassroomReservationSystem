package Staff;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import All.DatabaseConnection;
import java.util.logging.Level;

//@WebServlet("/staffLogin")
public class StaffLoginServlet extends HttpServlet {
     private static final Logger logger = Logger.getLogger(StaffLoginServlet.class.getName());

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

         logger.log(Level.INFO, "Attempting login for user: {0}", username);
        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String sql = "SELECT * FROM Staff WHERE username = ? AND password = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, username);
            stmt.setString(2, password);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("staffID", rs.getInt("staffID"));
                session.setAttribute("email", rs.getString("email"));
                session.setAttribute("username", username);
                session.setAttribute("password", password);
                session.setAttribute("icNumber", rs.getString("icNumber"));
                session.setAttribute("phoneNumber", rs.getString("phoneNumber"));
                session.setAttribute("fullName", rs.getString("fullName"));
                session.setAttribute("role", rs.getString("role")); // Assuming role is a column in the Staff table
                 logger.log(Level.INFO, "Login successful for user: {0}", username);
                response.sendRedirect("staffDashboard.jsp");
            } else {
                 logger.log(Level.WARNING, "Login failed for user: {0}", username);
                response.sendRedirect("staffLogin.jsp?error=invalid");
            }
        } catch (Exception e) {
             logger.log(Level.SEVERE, "Error during login for user: {0} - {1}", new Object[]{username, e.getMessage()});
            response.sendRedirect("staffLogin.jsp?error=error");
        }
    }
}
