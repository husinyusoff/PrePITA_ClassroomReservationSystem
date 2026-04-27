<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html>
    <head>
        <title>View Booking Status</title>
        <link rel="stylesheet" type="text/css" href="styles.css">
        <style>
            .results-section {
                background-color: white;
                padding: 20px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                margin-bottom: 20px;
                width: 100%;
            }

            .results-section h3 {
                margin-top: 0;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                margin-bottom: 20px;
            }

            th, td {
                padding: 10px;
                border: 1px solid #ddd;
                text-align: left;
            }

            th {
                background-color: #f4f4f4;
            }

            .export-link {
                display: block;
                margin: 10px 0;
                color: #007bff;
                text-decoration: none;
            }

            .export-link:hover {
                text-decoration: underline;
            }

            .center-text {
                text-align: center;
            }
        </style>
    </head>
    <body>
        <div class="header">
            <div class="logo-title">
                <img src="${pageContext.request.contextPath}/images/umt-logo.jpg" alt="UMT Logo" class="logo">
                <h1>CLASSROOM RESERVATION SYSTEM</h1>
            </div>
            <div class="user-info">
                <img src="${pageContext.request.contextPath}/images/user.png" alt="User Icon">
                <span>${sessionScope.username}</span>
            </div>
        </div>
        <div class="container">
            <div class="sidebar">
                <%
                    String role = (String) session.getAttribute("role");
                    if ("KPP".equals(role) || "PPH".equals(role)) {
                %>
                <a href="staffDashboard.jsp">Dashboard</a>
                <a href="manageProfile.jsp">Manage Profile</a>
                <a href="manageBookings.jsp">Manage Bookings</a>
                <a href="viewReport.jsp">View Report</a>
                <a href="calendar.jsp">Calendar</a>
                <a href="logout.jsp">Logout</a>
                <%
                } else {
                %>
                <a href="userDashboard.jsp">Dashboard</a>
                <a href="manageProfile.jsp">Manage Profile</a>
                <a href="bookingList.jsp">Booking List</a>
                <a href="listOfRooms.jsp">List of Rooms</a>
                <a href="viewReport.jsp">View Report</a>
                <a href="calendar.jsp">Calendar</a>
                <a href="logout.jsp">Logout</a>
                <%
                    }
                %>
            </div>
            <div class="content">
                <h2 class="center-text">Bookings with Status</h2>
                <div class="results-section">
                    <h3>Booking List</h3>
                    <a href="exportBookingStatusToPDF?bookingStatus=<%= request.getParameter("bookingStatus") %>" class="export-link" target="_blank">Export to PDF</a>
                    <table>
                        <tr>
                            <th>Booking ID</th>
                            <th>User ID</th>
                            <th>Room ID</th>
                            <th>Event Name</th>
                            <th>PTJ Programme</th>
                            <th>Date</th>
                            <th>Start Time</th>
                            <th>End Time</th>
                            <th>Status</th>
                            <th>Comment</th>
                        </tr>
                        <%
                            String bookingStatus = request.getParameter("bookingStatus");
                            if (bookingStatus != null && !bookingStatus.isEmpty()) {
                                try {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/classroom_reservation", "root", "admin");
                                    String query = "SELECT * FROM bookings WHERE status = ?";
                                    PreparedStatement pstmt = conn.prepareStatement(query);
                                    pstmt.setString(1, bookingStatus);
                                    ResultSet rs = pstmt.executeQuery();
                                    while (rs.next()) {
                                        out.println("<tr>");
                                        out.println("<td>" + rs.getInt("bookingID") + "</td>");
                                        out.println("<td>" + rs.getInt("userID") + "</td>");
                                        out.println("<td>" + rs.getString("roomID") + "</td>");
                                        out.println("<td>" + rs.getString("eventName") + "</td>");
                                        out.println("<td>" + rs.getString("ptjProgramme") + "</td>");
                                        out.println("<td>" + rs.getDate("date") + "</td>");
                                        out.println("<td>" + rs.getTime("startTime") + "</td>");
                                        out.println("<td>" + rs.getTime("endTime") + "</td>");
                                        out.println("<td>" + rs.getString("status") + "</td>");
                                        out.println("<td>" + rs.getString("comment") + "</td>");
                                        out.println("</tr>");
                                    }
                                    rs.close();
                                    pstmt.close();
                                    conn.close();
                                } catch (Exception e) {
                                    e.printStackTrace();
                                }
                            } else {
                                out.println("<p>No booking status provided.</p>");
                            }
                        %>
                    </table>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
