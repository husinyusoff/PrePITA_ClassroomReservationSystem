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

//@WebServlet("/processApproval")
public class ProcessApprovalServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String bookingID = request.getParameter("bookingID");
        String status = request.getParameter("status");
        String comment = request.getParameter("comment");

        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String sql = "UPDATE bookings SET status = ?, comment = ? WHERE bookingID = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, status);
            stmt.setString(2, comment);
            stmt.setString(3, bookingID);
            stmt.executeUpdate();

            response.sendRedirect("manageBookings.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("approveBooking.jsp?bookingID=" + bookingID);
        }
    }
}
