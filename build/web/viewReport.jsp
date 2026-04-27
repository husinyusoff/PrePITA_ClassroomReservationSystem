<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html>
    <head>
        <title>View Report</title>
        <link rel="stylesheet" type="text/css" href="styles.css">
        <style>
            .report-section {
                background-color: white;
                padding: 20px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                margin-bottom: 20px;
                width: 100%;
            }

            .report-section h3 {
                margin-top: 0;
            }

            .content {
                flex: 1;
                padding: 50px;
                display: flex;
                flex-direction: column;
                align-items: center;
                overflow-y: auto;
            }

            .content > h2 {
                width: 100%;
                text-align: center;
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
             
                <%
                } else {
                %>
                <a href="userDashboard.jsp">Dashboard</a>
                <a href="manageProfile.jsp">Manage Profile</a>
                <a href="bookingList.jsp">Booking List</a>
                <a href="listOfRooms.jsp">List of Rooms</a>
                <%
                    }

                    if ("KPP".equals(role)) {
                %>
                <a href="manageRooms.jsp">Manage Rooms</a>
                <a href="manageStaff.jsp">Manage Staff</a>
                <%
                } else if ("PPH".equals(role)) {
                %>
                <a href="listOfRooms.jsp">List of Rooms</a>
                <a href="manageUser.jsp">Manage User</a>
                <%
                    }
                %>
                <a href="viewReport.jsp">View Report</a>
                <a href="calendar.jsp">Calendar</a>
                <a href="logout.jsp">Logout</a>
            </div>
            <div class="content">
                <h2>View Report</h2>
                
                <div class="report-section">
                    <h3>Users List</h3>
                    <a href="exportUsersToPDF" class="export-link" target="_blank">Export to PDF</a>
                    <table>
                        <tr>
                            <th>User ID</th>
                            <th>Email</th>
                            <th>Username</th>
                            <th>Full Name</th>
                            <th>IC Number</th>
                            <th>Phone Number</th>
                        </tr>
                        <%
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/classroom_reservation", "root", "admin");
                                Statement stmt = conn.createStatement();
                                ResultSet rs = stmt.executeQuery("SELECT userID, email, username, fullName, icNumber, phoneNumber FROM users");
                                while (rs.next()) {
                                    out.println("<tr>");
                                    out.println("<td>" + rs.getInt("userID") + "</td>");
                                    out.println("<td>" + rs.getString("email") + "</td>");
                                    out.println("<td>" + rs.getString("username") + "</td>");
                                    out.println("<td>" + rs.getString("fullName") + "</td>");
                                    out.println("<td>" + rs.getString("icNumber") + "</td>");
                                    out.println("<td>" + rs.getString("phoneNumber") + "</td>");
                                    out.println("</tr>");
                                }
                                rs.close();
                                stmt.close();
                                conn.close();
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                        %>
                    </table>
                </div>

                <div class="report-section">
                    <h3>Staff List</h3>
                    <a href="exportStaffToPDF" class="export-link" target="_blank">Export to PDF</a>
                    <table>
                        <tr>
                            <th>Staff ID</th>
                            <th>Email</th>
                            <th>Username</th>
                            <th>Full Name</th>
                            <th>IC Number</th>
                            <th>Phone Number</th>
                            <th>Role</th>
                        </tr>
                        <%
                            try {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/classroom_reservation", "root", "admin");
                                Statement stmt = conn.createStatement();
                                ResultSet rs = stmt.executeQuery("SELECT staffID, email, username, fullName, icNumber, phoneNumber, role FROM staff");
                                while (rs.next()) {
                                    out.println("<tr>");
                                    out.println("<td>" + rs.getInt("staffID") + "</td>");
                                    out.println("<td>" + rs.getString("email") + "</td>");
                                    out.println("<td>" + rs.getString("username") + "</td>");
                                    out.println("<td>" + rs.getString("fullName") + "</td>");
                                    out.println("<td>" + rs.getString("icNumber") + "</td>");
                                    out.println("<td>" + rs.getString("phoneNumber") + "</td>");
                                    out.println("<td>" + rs.getString("role") + "</td>");
                                    out.println("</tr>");
                                }
                                rs.close();
                                stmt.close();
                                conn.close();
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                        %>
                    </table>
                </div>

                <div class="report-section">
                    <h3>Booking Status</h3>
                    <form action="viewBookingStatus.jsp" method="post">
                        <label for="bookingStatus">Booking Status:</label>
                        <select name="bookingStatus" id="bookingStatus">
                            <option value="approved">Approved</option>
                            <option value="rejected">Rejected</option>
                        </select>
                        <button type="submit">Check</button>
                    </form>
                </div>

                <div class="report-section">
                    <h3>Room Capacity</h3>
                    <form action="viewRoomCapacity.jsp" method="post">
                        <label for="roomCapacity">Room Capacity:</label>
                        <input type="number" name="roomCapacity" id="roomCapacity" required>
                        <button type="submit">Check</button>
                    </form>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
