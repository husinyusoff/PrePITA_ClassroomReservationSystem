<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html>
    <head>
        <title>View Room Capacity</title>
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
                <h2 class="center-text">Rooms Matching Capacity</h2>
                <div class="results-section">
                    <h3>Room List</h3>
                    <a href="exportRoomCapacityToPDF?roomCapacity=<%= request.getParameter("roomCapacity") %>" class="export-link" target="_blank">Export to PDF</a>
                    <table>
                        <tr>
                            <th>Room ID</th>
                            <th>Room Name</th>
                            <th>Level</th>
                            <th>Room Type</th>
                            <th>Capacity</th>
                        </tr>
                        <%
                            String roomCapacityStr = request.getParameter("roomCapacity");
                            if (roomCapacityStr != null && !roomCapacityStr.isEmpty()) {
                                int roomCapacity = Integer.parseInt(roomCapacityStr);
                                try {
                                    Class.forName("com.mysql.cj.jdbc.Driver");
                                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/classroom_reservation", "root", "admin");
                                    String query = "SELECT * FROM rooms WHERE capacity >= ?";
                                    PreparedStatement pstmt = conn.prepareStatement(query);
                                    pstmt.setInt(1, roomCapacity);
                                    ResultSet rs = pstmt.executeQuery();
                                    while (rs.next()) {
                                        out.println("<tr>");
                                        out.println("<td>" + rs.getString("roomID") + "</td>");
                                        out.println("<td>" + rs.getString("roomName") + "</td>");
                                        out.println("<td>" + rs.getInt("level") + "</td>");
                                        out.println("<td>" + rs.getString("roomType") + "</td>");
                                        out.println("<td>" + rs.getInt("capacity") + "</td>");
                                        out.println("</tr>");
                                    }
                                    rs.close();
                                    pstmt.close();
                                    conn.close();
                                } catch (Exception e) {
                                    e.printStackTrace();
                                }
                            } else {
                                out.println("<p>No capacity provided.</p>");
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
