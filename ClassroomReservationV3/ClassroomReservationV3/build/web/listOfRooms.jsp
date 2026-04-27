<%@page import="java.sql.SQLException"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.ResultSet" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <title>List of Rooms</title>
        <link rel="stylesheet" type="text/css" href="styles.css">
        <script>
            function filterRooms() {
                const filterType = document.getElementById("filterType").value;
                const filterValue = document.getElementById("filterValue").value;
                const rows = document.querySelectorAll("table tbody tr");

                rows.forEach(row => {
                    const rowType = row.getAttribute("data-" + filterType);
                    if (filterValue === "" || rowType === filterValue) {
                        row.style.display = "";
                    } else {
                        row.style.display = "none";
                    }
                });
            }

            function populateFilterValues() {
                const filterType = document.getElementById("filterType").value;
                const filterValueDropdown = document.getElementById("filterValue");
                filterValueDropdown.innerHTML = '<option value="">Select Value</option>';

                let values = [];
                const rows = document.querySelectorAll("table tbody tr");

                rows.forEach(row => {
                    const rowType = row.getAttribute("data-" + filterType);
                    if (rowType && !values.includes(rowType)) {
                        values.push(rowType);
                    }
                });

                values.forEach(value => {
                    const option = document.createElement('option');
                    option.value = value;
                    option.textContent = value;
                    filterValueDropdown.appendChild(option);
                });

                filterRooms(); // To filter rooms based on the selected value immediately
            }

            document.addEventListener("DOMContentLoaded", function () {
                document.getElementById("filterType").addEventListener("change", populateFilterValues);
                document.getElementById("filterValue").addEventListener("change", filterRooms);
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
                    if ("KPP".equals(role) || "PPH".equals(role)) {
                %>
                <a href="viewReport.jsp">View Report</a>
                <%
                    }
                %>
                <a href="calendar.jsp">Calendar</a>
                <a href="logout.jsp">Logout</a>
            </div>
            <div class="content">
                <div class="rooms-list-container">
                    <h2>List of Rooms</h2>
                    <div>
                        <label for="filterType">Filter by:</label>
                        <select id="filterType" name="filterType">
                            <option value="">Select Filter Type</option>
                            <option value="roomType">Room Type</option>
                            <option value="level">Level</option>
                            <option value="capacity">Capacity</option>
                        </select>

                        <label for="filterValue">Value:</label>
                        <select id="filterValue" name="filterValue">
                            <option value="">Select Value</option>
                        </select>
                    </div>
                    <table class="rooms-list-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Room ID</th>
                                <th>Room Name</th>
                                <th>Level</th>
                                <th>Room Type</th>
                                <th>Capacity</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                Connection conn = null;
                                PreparedStatement stmt = null;
                                ResultSet rs = null;

                                try {
                                    conn = All.DatabaseConnection.initializeDatabase();
                                    String sql = "SELECT * FROM Rooms";
                                    stmt = conn.prepareStatement(sql);
                                    rs = stmt.executeQuery();

                                    int count = 1;
                                    while (rs.next()) {
                                        String roomID = rs.getString("roomID");
                                        String roomName = rs.getString("roomName");
                                        int level = rs.getInt("level");
                                        String roomType = rs.getString("roomType");
                                        int capacity = rs.getInt("capacity");
                            %>
                            <tr data-roomType="<%= roomType%>" data-level="<%= level%>" data-capacity="<%= capacity%>">
                                <td><%= count++%></td>
                                <td><%= roomID%></td>
                                <td><%= roomName%></td>
                                <td><%= level%></td>
                                <td><%= roomType%></td>
                                <td><%= capacity%></td>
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
