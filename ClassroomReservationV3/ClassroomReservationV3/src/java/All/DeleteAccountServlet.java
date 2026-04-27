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

//@WebServlet("/deleteAccount")
public class DeleteAccountServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || (session.getAttribute("userID") == null && session.getAttribute("staffID") == null)) {
            response.sendRedirect("index.jsp");
            return;
        }

        String icNumber = request.getParameter("icNumber");
        String password = request.getParameter("password");
        boolean isUser = session.getAttribute("userID") != null;
        int id = isUser ? (Integer) session.getAttribute("userID") : (Integer) session.getAttribute("staffID");
        String table = isUser ? "Users" : "Staff";
        String idField = isUser ? "userID" : "staffID";

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            // Verify IC number and password
            String verifySql = "SELECT COUNT(*) FROM " + table + " WHERE " + idField + " = ? AND icNumber = ? AND password = ?";
            PreparedStatement verifyStmt = conn.prepareStatement(verifySql);
            verifyStmt.setInt(1, id);
            verifyStmt.setString(2, icNumber);
            verifyStmt.setString(3, password);
            ResultSet rs = verifyStmt.executeQuery();
            rs.next();

            if (rs.getInt(1) == 1) {
                // Delete account
                String deleteSql = "DELETE FROM " + table + " WHERE " + idField + " = ?";
                PreparedStatement deleteStmt = conn.prepareStatement(deleteSql);
                deleteStmt.setInt(1, id);
                deleteStmt.executeUpdate();

                session.invalidate();
                if (isUser) {
                    response.sendRedirect("login.jsp"); // Redirect to user login
                } else {
                    response.sendRedirect("staffLogin.jsp"); // Redirect to staff login
                }
            } else {
                response.sendRedirect("deleteAccount.jsp?error=invalid");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("deleteAccount.jsp?error=error");
        }
    }
}
