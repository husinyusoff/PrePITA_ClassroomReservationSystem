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

//@WebServlet("/updateBookingStatus")
public class UpdateBookingStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("staffID") == null) {
            response.sendRedirect("staffLogin.jsp");
            return;
        }

        int bookingID = Integer.parseInt(request.getParameter("bookingID"));
        String status = request.getParameter("status");

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String sql = "UPDATE Bookings SET status = ? WHERE bookingID = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, status);
            stmt.setInt(2, bookingID);
            stmt.executeUpdate();

            response.sendRedirect("manageBookings.jsp");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
