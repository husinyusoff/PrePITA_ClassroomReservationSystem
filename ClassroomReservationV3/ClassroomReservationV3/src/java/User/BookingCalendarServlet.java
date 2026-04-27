package User;

import All.DatabaseConnection;
import Staff.Booking;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

//@WebServlet("/bookingCalendar")
public class BookingCalendarServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String monthParam = request.getParameter("month");
        String yearParam = request.getParameter("year");

        int month = (monthParam != null) ? Integer.parseInt(monthParam) : Calendar.getInstance().get(Calendar.MONTH) + 1;
        int year = (yearParam != null) ? Integer.parseInt(yearParam) : Calendar.getInstance().get(Calendar.YEAR);

        List<Booking> bookings = new ArrayList<>();
        try (Connection conn = DatabaseConnection.initializeDatabase()) {
            String sql = "SELECT * FROM bookings WHERE MONTH(date) = ? AND YEAR(date) = ? AND status != 'rejected'";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, month);
            stmt.setInt(2, year);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Booking booking = new Booking();
                booking.setBookingID(rs.getInt("bookingID"));
                booking.setUserID(rs.getInt("userID"));
                booking.setRoomID(rs.getString("roomID"));
                booking.setEventName(rs.getString("eventName"));
                booking.setPtjProgramme(rs.getString("ptjProgramme"));
                booking.setDate(rs.getDate("date"));
                booking.setStartTime(rs.getTime("startTime"));
                booking.setEndTime(rs.getTime("endTime"));
                booking.setStatus(rs.getString("status"));
                bookings.add(booking);
            }

            request.setAttribute("bookings", bookings);
            request.getRequestDispatcher("calendar.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
