package All;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

//@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || (session.getAttribute("userID") == null && session.getAttribute("staffID") == null)) {
            response.sendRedirect("index.jsp");
            return;
        }

        String email = request.getParameter("email");
        String fullName = request.getParameter("fullName");
        String icNumber = request.getParameter("icNumber");
        String phoneNumber = request.getParameter("phoneNumber");
        String password = request.getParameter("password");
        boolean isUser = session.getAttribute("userID") != null;
        int id = isUser ? (Integer) session.getAttribute("userID") : (Integer) session.getAttribute("staffID");
        String table = isUser ? "Users" : "Staff";
        String idField = isUser ? "userID" : "staffID";

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            // Check for existing IC number conflict
            String checkSql = "SELECT COUNT(*) FROM " + table + " WHERE icNumber = ? AND " + idField + " != ?";
            PreparedStatement checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setString(1, icNumber);
            checkStmt.setInt(2, id);
            ResultSet rs = checkStmt.executeQuery();
            rs.next();
            if (rs.getInt(1) > 0) {
                session.setAttribute("updateError", "User with this IC number already exists. Please log in.");
                response.sendRedirect("manageProfile.jsp");
                return;
            }

            // Update user or staff information
            StringBuilder sql = new StringBuilder("UPDATE " + table + " SET email = ?, fullName = ?, icNumber = ?, phoneNumber = ?");
            if (password != null && !password.isEmpty()) {
                sql.append(", password = ?");
            }
            sql.append(" WHERE ").append(idField).append(" = ?");

            PreparedStatement stmt = conn.prepareStatement(sql.toString());
            stmt.setString(1, email);
            stmt.setString(2, fullName);
            stmt.setString(3, icNumber);
            stmt.setString(4, phoneNumber);
            if (password != null && !password.isEmpty()) {
                stmt.setString(5, password);
                stmt.setInt(6, id);
            } else {
                stmt.setInt(5, id);
            }
            stmt.executeUpdate();

            // Update session attributes
            session.setAttribute("email", email);
            session.setAttribute("fullName", fullName);
            session.setAttribute("icNumber", icNumber);
            session.setAttribute("phoneNumber", phoneNumber);

            response.sendRedirect("manageProfile.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manageProfile.jsp?error=updateFailed");
        }
    }
}
