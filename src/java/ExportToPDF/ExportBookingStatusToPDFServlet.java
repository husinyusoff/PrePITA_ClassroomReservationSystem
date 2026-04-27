package ExportToPDF;

import com.itextpdf.text.Document;
import com.itextpdf.text.Element;
import com.itextpdf.text.Phrase;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/exportBookingStatusToPDF")
public class ExportBookingStatusToPDFServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=booking_status.pdf");

        Document document = new Document();
        try {
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            PdfPTable table = new PdfPTable(10); // Adjusted the number of columns
            table.setWidthPercentage(100);
            table.setSpacingBefore(10f);
            table.setSpacingAfter(10f);

            PdfPCell cell = new PdfPCell(new Phrase("Bookings with Status"));
            cell.setColspan(10);
            cell.setHorizontalAlignment(Element.ALIGN_CENTER);
            table.addCell(cell);

            table.addCell("Booking ID");
            table.addCell("User ID");
            table.addCell("Room ID");
            table.addCell("Event Name");
            table.addCell("PTJ Programme");
            table.addCell("Date");
            table.addCell("Start Time");
            table.addCell("End Time");
            table.addCell("Status");
            table.addCell("Comment");

            String bookingStatus = request.getParameter("bookingStatus");
            if (bookingStatus != null && !bookingStatus.isEmpty()) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/classroom_reservation", "root", "admin");
                String query = "SELECT * FROM bookings WHERE status = ?";
                PreparedStatement pstmt = conn.prepareStatement(query);
                pstmt.setString(1, bookingStatus);
                ResultSet rs = pstmt.executeQuery();
                while (rs.next()) {
                    table.addCell(String.valueOf(rs.getInt("bookingID")));
                    table.addCell(String.valueOf(rs.getInt("userID")));
                    table.addCell(rs.getString("roomID"));
                    table.addCell(rs.getString("eventName"));
                    table.addCell(rs.getString("ptjProgramme"));
                    table.addCell(rs.getDate("date").toString());
                    table.addCell(rs.getTime("startTime").toString());
                    table.addCell(rs.getTime("endTime").toString());
                    table.addCell(rs.getString("status"));
                    table.addCell(rs.getString("comment"));
                }
                rs.close();
                pstmt.close();
                conn.close();
            } else {
                document.add(new Phrase("No booking status provided."));
            }

            document.add(table);
            document.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
