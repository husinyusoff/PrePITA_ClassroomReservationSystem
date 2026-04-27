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

@WebServlet("/exportRoomCapacityToPDF")
public class ExportRoomCapacityToPDFServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=room_capacity.pdf");

        Document document = new Document();
        try {
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            PdfPTable table = new PdfPTable(5); // Adjusted the number of columns
            table.setWidthPercentage(100);
            table.setSpacingBefore(10f);
            table.setSpacingAfter(10f);

            PdfPCell cell = new PdfPCell(new Phrase("Rooms Matching Capacity"));
            cell.setColspan(5);
            cell.setHorizontalAlignment(Element.ALIGN_CENTER);
            table.addCell(cell);

            table.addCell("Room ID");
            table.addCell("Room Name");
            table.addCell("Level");
            table.addCell("Room Type");
            table.addCell("Capacity");

            String roomCapacityStr = request.getParameter("roomCapacity");
            if (roomCapacityStr != null && !roomCapacityStr.isEmpty()) {
                int roomCapacity = Integer.parseInt(roomCapacityStr);
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/classroom_reservation", "root", "admin");
                String query = "SELECT * FROM rooms WHERE capacity >= ?";
                PreparedStatement pstmt = conn.prepareStatement(query);
                pstmt.setInt(1, roomCapacity);
                ResultSet rs = pstmt.executeQuery();
                while (rs.next()) {
                    table.addCell(rs.getString("roomID"));
                    table.addCell(rs.getString("roomName"));
                    table.addCell(String.valueOf(rs.getInt("level")));
                    table.addCell(rs.getString("roomType"));
                    table.addCell(String.valueOf(rs.getInt("capacity")));
                }
                rs.close();
                pstmt.close();
                conn.close();
            } else {
                document.add(new Phrase("No capacity provided."));
            }

            document.add(table);
            document.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
