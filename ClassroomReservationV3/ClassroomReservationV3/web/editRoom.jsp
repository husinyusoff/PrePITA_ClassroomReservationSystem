<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit Room</title>
        <link rel="stylesheet" type="text/css" href="styles.css">
        <style>
            .edit-room-container {
                background-color: white;
                padding: 40px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                width: 100%;
                max-width: 500px;
                margin: 20px auto;
                text-align: left;
            }

            .edit-room-container h2 {
                margin-bottom: 20px;
                color: #4a4a4a;
                text-align: center;
            }

            .edit-room-container label {
                display: block;
                margin: 10px 0 5px;
                font-weight: bold;
            }

            .edit-room-container input[type="text"],
            .edit-room-container input[type="number"] {
                width: calc(100% - 20px);
                padding: 10px;
                margin: 10px 0;
                border: 1px solid #ccc;
                border-radius: 5px;
                transition: border-color 0.3s;
                box-sizing: border-box;
            }

            .edit-room-container input[type="text"]:focus,
            .edit-room-container input[type="number"]:focus {
                border-color: #007bff;
            }

            .edit-room-container .button-container {
                text-align: center;
                margin-top: 20px;
            }

            .edit-room-container .button {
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
                border: none;
            }

            .edit-room-container .button:hover {
                background-color: #218838;
            }

            .edit-room-container .back-button {
                background-color: #007bff;
            }

            .edit-room-container .back-button:hover {
                background-color: #0056b3;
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
            <a href="calendar.jsp">Calendar</a>
            <a href="logout.jsp">Logout</a>
            </div>
            <div class="content">
                <div class="edit-room-container">
                    <h2>Edit Room</h2>
                    <%
                        String roomID = request.getParameter("roomID");
                        Connection conn = null;
                        PreparedStatement stmt = null;
                        ResultSet rs = null;
                        String roomName = "";
                        int level = 0;
                        String roomType = "";
                        int capacity = 0;

                        try {
                            conn = All.DatabaseConnection.initializeDatabase();
                            String sql = "SELECT * FROM Rooms WHERE roomID = ?";
                            stmt = conn.prepareStatement(sql);
                            stmt.setString(1, roomID);
                            rs = stmt.executeQuery();

                            if (rs.next()) {
                                roomName = rs.getString("roomName");
                                level = rs.getInt("level");
                                roomType = rs.getString("roomType");
                                capacity = rs.getInt("capacity");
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
                    <form action="updateRoom" method="post">
                        <input type="hidden" name="originalRoomID" value="<%= roomID%>">
                        <label for="roomID">Room ID:</label>
                        <input type="text" id="roomID" name="roomID" value="<%= roomID%>" required>

                        <label for="roomName">Room Name:</label>
                        <input type="text" id="roomName" name="roomName" value="<%= roomName%>" required>

                        <label for="level">Level:</label>
                        <input type="number" id="level" name="level" value="<%= level%>" required>

                        <label for="roomType">Room Type:</label>
                        <input type="text" id="roomType" name="roomType" value="<%= roomType%>" required>

                        <label for="capacity">Capacity:</label>
                        <input type="number" id="capacity" name="capacity" value="<%= capacity%>" required>

                        <div class="button-container">
                            <input type="submit" class="button" value="Update">
                            <a href="manageRooms.jsp" class="button back-button">Back</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
