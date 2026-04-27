package User;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Time;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import All.DatabaseConnection;

//@WebServlet("/createBooking")
public class CreateBookingServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String username = (String) session.getAttribute("username");
        if (username == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String roomID = request.getParameter("roomID");
        String eventName = request.getParameter("eventName");
        String ptjProgramme = request.getParameter("ptjProgramme");
        String dateStr = request.getParameter("date");
        String startTimeStr = request.getParameter("startTime");
        String endTimeStr = request.getParameter("endTime");

        // Convert date and time strings to java.sql.Date and java.sql.Time
        Date date = Date.valueOf(dateStr);
        Time startTime = Time.valueOf(startTimeStr + ":00");
        Time endTime = Time.valueOf(endTimeStr + ":00");

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            int userID = getUserID(username, conn);
            if (userID == -1) {
                response.sendRedirect("login.jsp");
                return;
            }

            String sql = "INSERT INTO bookings (userID, roomID, eventName, ptjProgramme, date, startTime, endTime, status) VALUES (?, ?, ?, ?, ?, ?, ?, 'pending')";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, userID);
            stmt.setString(2, roomID);
            stmt.setString(3, eventName);
            stmt.setString(4, ptjProgramme);
            stmt.setDate(5, date);
            stmt.setTime(6, startTime);
            stmt.setTime(7, endTime);
            stmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("bookingList.jsp");
    }

    private int getUserID(String username, Connection conn) {
        int userID = -1;
        try {
            String query = "SELECT userID FROM Users WHERE username = ?";
            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setString(1, username);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                userID = rs.getInt("userID");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return userID;
    }
}
