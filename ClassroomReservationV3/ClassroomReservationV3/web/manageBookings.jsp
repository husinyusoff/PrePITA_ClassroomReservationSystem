<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Manage Bookings</title>
        <link rel="stylesheet" type="text/css" href="./styles.css">
        <style>

            .filter-container {
                margin-bottom: 20px;
            }

            .filter-container label {
                margin-right: 10px;
                font-weight: bold;
            }

            .filter-container select {
                padding: 8px;
                margin-right: 10px;
                border: 1px solid #ccc;
                border-radius: 5px;
                background-color: #fff;
                font-size: 14px;
                transition: border-color 0.3s, box-shadow 0.3s;
            }

            .filter-container select:focus {
                border-color: #007bff;
                box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
            }
        </style>
        <script>
            function filterBookings(status) {
                const rows = document.querySelectorAll("table tbody tr");
                rows.forEach(row => {
                    const bookingStatus = row.getAttribute("data-status");
                    if (status === 'all' || bookingStatus === status) {
                        row.style.display = "";
                    } else {
                        row.style.display = "none";
                    }
                });

                const actionHeader = document.getElementById("actionHeader");
                if (status === "pending") {
                    actionHeader.style.display = "";
                } else {
                    actionHeader.style.display = "none";
                }

                const actionCells = document.querySelectorAll("td.actionCell");
                actionCells.forEach(cell => {
                    if (status === "pending") {
                        cell.style.display = "";
                    } else {
                        cell.style.display = "none";
                    }
                });
            }

            document.addEventListener("DOMContentLoaded", function () {
                filterBookings('pending');
                document.getElementById("statusFilter").addEventListener("change", function () {
                    filterBookings(this.value);
                });
            });
        </script>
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
                <div class="manage-bookings-container">
                    <h2>Manage Bookings</h2>
                    <div class="filter-container">
                        <label for="statusFilter">Filter by status:</label>
                        <select id="statusFilter">
                            <option value="pending" selected>Pending</option>
                            <option value="approved">Approved</option>
                            <option value="rejected">Rejected</option>
                            <option value="all">All</option>
                        </select>
                    </div>
                    <table class="bookings-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Booking ID</th>
                                <th>User Information</th>
                                <th>Room Information</th>
                                <th>Event Name</th>
                                <th>PTJ/Faculty</th>
                                <th>Date</th>
                                <th>Start Time</th>
                                <th>End Time</th>
                                <th>Status</th>
                                <th>Comment</th>
                                <th id="actionHeader">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                int i = 1;
                                Connection conn = null;
                                PreparedStatement stmt = null;
                                ResultSet rs = null;
                                try {
                                    conn = All.DatabaseConnection.initializeDatabase();
                                    String sql = "SELECT b.bookingID, b.userID, u.fullName, u.email, u.icNumber, b.roomID, r.roomName, b.eventName, b.ptjProgramme, b.date, b.startTime, b.endTime, b.status, b.comment "
                                            + "FROM bookings b "
                                            + "JOIN users u ON b.userID = u.userID "
                                            + "JOIN rooms r ON b.roomID = r.roomID;";
                                    stmt = conn.prepareStatement(sql);
                                    rs = stmt.executeQuery();
                                    while (rs.next()) {
                            %>
                            <tr data-status="<%= rs.getString("status")%>">
                                <td><%= i++%></td>
                                <td><%= rs.getString("bookingID")%></td>
                                <td><strong>User ID:</strong> <%= rs.getInt("userID")%><br><strong>Full Name:</strong> <%= rs.getString("fullName")%><br><strong>Email:</strong> <%= rs.getString("email")%><br><strong>IC Number:</strong> <%= rs.getString("icNumber")%></td>
                                <td><strong>Room ID:</strong> <%= rs.getString("roomID")%> <br><strong>Name:</strong> <%= rs.getString("roomName")%></td>
                                <td><%= rs.getString("eventName")%></td>
                                <td><%= rs.getString("ptjProgramme")%></td>
                                <td><%= rs.getDate("date")%></td>
                                <td><%= rs.getString("startTime")%></td>
                                <td><%= rs.getString("endTime")%></td>
                                <td><%= rs.getString("status")%></td>
                                <td><%= rs.getString("comment")%></td>
                                <td class="actionCell">
                                    <%
                                        if ("pending".equals(rs.getString("status"))) {
                                    %>
                                    <a href="approveBooking.jsp?bookingID=<%= rs.getString("bookingID")%>">Approve/Reject</a>
                                    <%
                                        }
                                    %>
                                </td>
                            </tr>
                            <%
                                    }
                                } catch (Exception e) {
                                    e.printStackTrace();
                                } finally {
                                    if (rs != null) try {
                                        rs.close();
                                    } catch (SQLException e) {
                                    }
                                    if (stmt != null) try {
                                        stmt.close();
                                    } catch (SQLException e) {
                                    }
                                    if (conn != null) try {
                                        conn.close();
                                    } catch (SQLException e) {
                                    }
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
