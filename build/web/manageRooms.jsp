<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Manage Rooms</title>
        <link rel="stylesheet" type="text/css" href="./styles.css">
        <style>
            .manage-rooms-container {
                background-color: white;
                padding: 40px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                width: 100%;
                max-width: 800px;
                margin: 20px auto;
                text-align: center;
            }

            .manage-rooms-container h1 {
                margin-bottom: 20px;
                color: #4a4a4a;
                text-align: center;
            }

            .filter-container {
                margin-bottom: 20px;
                text-align: center;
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

            .rooms-table {
                width: 100%;
                border-collapse: collapse;
                margin-bottom: 20px;
            }

            .rooms-table th,
            .rooms-table td {
                padding: 10px;
                text-align: left;
                border-bottom: 1px solid #ddd;
            }

            .rooms-table th {
                background-color: #f4f4f4;
            }

            .rooms-table tr:nth-child(even) {
                background-color: #f9f9f9;
            }

            .rooms-table tr:hover {
                background-color: #f1f1f1;
            }

            .button-container {
                text-align: center;
                margin-top: 20px;
            }

            .button {
                display: inline-block;
                padding: 10px 20px;
                background-color: #28a745;
                color: white;
                text-decoration: none;
                border-radius: 5px;
                transition: background-color 0.3s;
                text-align: center;
                cursor: pointer;
                margin: 10px 5px;
                font-size: 16px;
            }

            .button:hover {
                background-color: #218838;
            }

            .edit-button {
                color: #007bff;
                text-decoration: none;
            }

            .edit-button:hover {
                text-decoration: underline;
            }

            .delete-button {
                color: #dc3545;
                text-decoration: none;
            }

            .delete-button:hover {
                text-decoration: underline;
            }
        </style>
        <script>
            let rooms = [];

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
                switch (filterType) {
                    case 'roomType':
                        values = [...new Set(rooms.map(room => room.roomType))];
                        break;
                    case 'level':
                        values = [...new Set(rooms.map(room => room.level))];
                        break;
                    case 'capacity':
                        values = [...new Set(rooms.map(room => room.capacity))];
                        break;
                }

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
                 <a href="viewReport.jsp">View Report</a>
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
                <div class="manage-rooms-container">
                    <h2>Manage Rooms</h2>
                    <%
                        // Retrieve room data from the database
                        List<Map<String, String>> rooms = new ArrayList<>();

                        try (Connection conn = All.DatabaseConnection.initializeDatabase()) {
                            String roomQuery = "SELECT roomID, roomName, roomType, level, capacity FROM Rooms";
                            try (PreparedStatement stmt = conn.prepareStatement(roomQuery)) {
                                ResultSet rs = stmt.executeQuery();
                                while (rs.next()) {
                                    Map<String, String> room = new HashMap<>();
                                    room.put("roomID", rs.getString("roomID"));
                                    room.put("roomName", rs.getString("roomName"));
                                    room.put("roomType", rs.getString("roomType"));
                                    room.put("level", rs.getString("level"));
                                    room.put("capacity", rs.getString("capacity"));
                                    rooms.add(room);
                                }
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        }

                        // Convert room data to JavaScript array
                        StringBuilder roomsJsArray = new StringBuilder();
                        roomsJsArray.append("[");
                        for (Map<String, String> room : rooms) {
                            roomsJsArray.append("{");
                            roomsJsArray.append("\"roomID\":\"").append(room.get("roomID")).append("\",");
                            roomsJsArray.append("\"roomName\":\"").append(room.get("roomName")).append("\",");
                            roomsJsArray.append("\"roomType\":\"").append(room.get("roomType")).append("\",");
                            roomsJsArray.append("\"level\":\"").append(room.get("level")).append("\",");
                            roomsJsArray.append("\"capacity\":\"").append(room.get("capacity")).append("\"");
                            roomsJsArray.append("},");
                        }
                        if (roomsJsArray.length() > 1) {
                            roomsJsArray.setLength(roomsJsArray.length() - 1); // Remove the trailing comma
                        }
                        roomsJsArray.append("]");
                    %>
                    <script>
                        rooms = <%= roomsJsArray.toString()%>;
                    </script>
                    <div class="filter-container">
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
                    <table class="rooms-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Room ID</th>
                                <th>Room Name</th>
                                <th>Level</th>
                                <th>Room Type</th>
                                <th>Capacity</th>
                                <th>Edit</th>
                                <th>Delete</th>
                            </tr>
                        </thead>
                        <tbody id="roomTableBody">
                            <%
                                int i = 1;
                                for (Map<String, String> room : rooms) {
                            %>
                            <tr data-roomType="<%= room.get("roomType")%>" data-level="<%= room.get("level")%>" data-capacity="<%= room.get("capacity")%>">
                                <td><%= i++%></td>
                                <td><%= room.get("roomID")%></td>
                                <td><%= room.get("roomName")%></td>
                                <td><%= room.get("level")%></td>
                                <td><%= room.get("roomType")%></td>
                                <td><%= room.get("capacity")%></td>
                                <td><a class="edit-button" href="editRoom.jsp?roomID=<%= room.get("roomID")%>">Edit</a></td>
                                <td><a class="delete-button" href="deleteRoom?roomID=<%= room.get("roomID")%>">Delete</a></td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                    <a href="newRoom.jsp" class="button">New Room</a>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
