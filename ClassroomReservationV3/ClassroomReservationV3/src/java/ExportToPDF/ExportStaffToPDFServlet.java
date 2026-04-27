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
import java.sql.ResultSet;
import java.sql.Statement;

@WebServlet("/exportStaffToPDF")
public class ExportStaffToPDFServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=staff_list.pdf");

        Document document = new Document();
        try {
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            PdfPTable table = new PdfPTable(7); // Adjusted the number of columns
            table.setWidthPercentage(100);
            table.setSpacingBefore(10f);
            table.setSpacingAfter(10f);

            PdfPCell cell = new PdfPCell(new Phrase("Staff List"));
            cell.setColspan(7);
            cell.setHorizontalAlignment(Element.ALIGN_CENTER);
            table.addCell(cell);

            table.addCell("Staff ID");
            table.addCell("Email");
            table.addCell("Username");
            table.addCell("Full Name");
            table.addCell("IC Number");
            table.addCell("Phone Number");
            table.addCell("Role");

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/classroom_reservation", "root", "admin");
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT staffID, email, username, fullName, icNumber, phoneNumber, role FROM staff");
            while (rs.next()) {
                table.addCell(String.valueOf(rs.getInt("staffID")));
                table.addCell(rs.getString("email"));
                table.addCell(rs.getString("username"));
                table.addCell(rs.getString("fullName"));
                table.addCell(rs.getString("icNumber"));
                table.addCell(rs.getString("phoneNumber"));
                table.addCell(rs.getString("role"));
            }
            rs.close();
            stmt.close();
            conn.close();

            document.add(table);
            document.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
