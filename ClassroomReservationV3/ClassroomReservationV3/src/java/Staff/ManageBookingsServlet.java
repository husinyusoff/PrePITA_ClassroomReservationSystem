package Staff;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import All.DatabaseConnection;
import java.sql.SQLException;
import javax.servlet.http.HttpSession;

//@WebServlet("/manageBookings")
public class ManageBookingsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("staffID") == null) {
            response.sendRedirect("staffLogin.jsp");
            return;
        }

        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        try {
            conn = DatabaseConnection.initializeDatabase();
            String sql = "SELECT b.bookingID, b.userID, u.fullName, u.email, u.icNumber, b.roomID,r.roomName, b.eventName, b.ptjProgramme, b.date, b.startTime, b.endTime, b.status FROM bookings b JOIN users u ON b.userID = u.userID JOIN rooms r ON b.roomID= r.roomID;";
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();
            request.setAttribute("bookings", rs);
            request.getRequestDispatcher("manageBookings.jsp").forward(request, response);
        } catch (IOException | ClassNotFoundException | SQLException | ServletException e) {
        } finally {
            if (rs != null) try {
                rs.close();
            } catch (SQLException e) {
            }
            if (stmt != null) try {
                stmt.close();
            } catch (SQLException e) {
            }
            if (conn != null) try {
                conn.close();
            } catch (SQLException e) {
            }
        }
    }
}
