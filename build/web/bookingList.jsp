<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="All.DatabaseConnection" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <title>List of Bookings</title>
        <link rel="stylesheet" type="text/css" href="./styles.css">
        <script>
            function filterBookings(type) {
                const rows = document.querySelectorAll("table tbody tr");
                const userID = "<%= session.getAttribute("userID")%>";
                rows.forEach(row => {
                    const bookingUserID = row.getAttribute("data-userid");
                    if (type === 'your' && bookingUserID !== userID) {
                        row.style.display = "none";
                    } else if (type === 'your' && bookingUserID === userID) {
                        row.style.display = "";
                    } else {
                        row.style.display = "";
                    }
                });

                // Sort the rows if "all" is selected
                if (type === 'all') {
                    const sortedRows = Array.from(rows).sort((a, b) => {
                        const dateA = new Date(a.getAttribute("data-date"));
                        const dateB = new Date(b.getAttribute("data-date"));
                        return dateB - dateA; // Sort by date, newest to oldest
                    });
                    const tbody = document.querySelector("table tbody");
                    tbody.innerHTML = '';
                    sortedRows.forEach(row => {
                        tbody.appendChild(row);
                    });
                }
            }

            document.addEventListener("DOMContentLoaded", function () {
                filterBookings('your'); // Default filter to 'Your Booking'
                document.getElementById("bookingFilter").addEventListener("change", function () {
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
                <a href="calendar.jsp">Calendar</a>
                <a href="logout.jsp">Logout</a>
            </div>
            <div class="content">
                <div class="booking-list-container">
                    <h2>List of Bookings</h2>
                    <div>
                        <label for="bookingFilter">Filter by:</label>
                        <select id="bookingFilter">
                            <option value="your" selected>Your Booking</option>
                            <option value="all">All Booking</option>
                        </select>
                    </div>
                    <table class="booking-list-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Booking ID</th>
                                <th>User ID</th>
                                <th>Room Information</th>
                                <th>Event Name</th>
                                <th>PTJ/Faculty</th>
                                <th>Date</th>
                                <th>Start Time</th>
                                <th>End Time</th>
                                <th>Status</th>
                                <th>Comment</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                int i = 1;
                                Connection conn = null;
                                PreparedStatement stmt = null;
                                ResultSet rs = null;
                                try {
                                    conn = DatabaseConnection.initializeDatabase();
                                    String sql = "SELECT b.bookingID, b.userID, u.username, b.roomID, r.roomName, b.eventName, b.ptjProgramme, b.date, b.startTime, b.endTime, b.status, b.comment "
                                            + "FROM bookings b "
                                            + "JOIN users u ON b.userID = u.userID "
                                            + "JOIN rooms r ON b.roomID = r.roomID "
                                            + "ORDER BY b.date DESC;"; // Order by date descending
                                    stmt = conn.prepareStatement(sql);
                                    rs = stmt.executeQuery();
                                    while (rs.next()) {
                            %>
                            <tr data-userid="<%= rs.getInt("userID")%>" data-date="<%= rs.getDate("date")%>">
                                <td><%= i++%></td>
                                <td><%= rs.getString("bookingID")%></td>
                                <td><%= rs.getInt("userID")%></td>
                                <td>ID: <%= rs.getString("roomID")%> <br>Name: <%= rs.getString("roomName")%></td>
                                <td><%= rs.getString("eventName")%></td>
                                <td><%= rs.getString("ptjProgramme")%></td>
                                <td><%= rs.getDate("date")%></td>
                                <td><%= rs.getString("startTime")%></td>
                                <td><%= rs.getString("endTime")%></td>
                                <td><%= rs.getString("status")%></td>
                                <td><%= rs.getString("comment")%></td>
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
                    <a href="newBooking.jsp" class="button">New Booking</a>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
