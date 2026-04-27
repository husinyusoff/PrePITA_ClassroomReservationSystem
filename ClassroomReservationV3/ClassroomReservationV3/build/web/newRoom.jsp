<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Add New Room</title>
        <link rel="stylesheet" type="text/css" href="styles.css">
        <style>
            .add-room-container {
                background-color: white;
                padding: 40px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                width: 100%;
                max-width: 500px;
                margin: 20px auto;
                text-align: center;
            }

            .add-room-container h2 {
                margin-bottom: 20px;
                color: #4a4a4a;
                text-align: center;
            }

            .add-room-container label {
                display: block;
                margin-top: 10px;
                text-align: left;
                font-weight: bold;
            }

            .add-room-container input[type="text"],
            .add-room-container input[type="number"] {
                width: calc(100% - 20px);
                padding: 10px;
                margin: 10px 0;
                border: 1px solid #ccc;
                border-radius: 5px;
                transition: border-color 0.3s;
                box-sizing: border-box;
            }

            .add-room-container input[type="text"]:focus,
            .add-room-container input[type="number"]:focus {
                border-color: #007bff;
            }

            .add-room-container input[type="submit"] {
                padding: 10px 20px;
                background-color: #28a745;
                color: white;
                text-decoration: none;
                border-radius: 5px;
                transition: background-color 0.3s;
                border: none;
                cursor: pointer;
                margin-top: 20px;
                font-size: 16px;
                display: inline-block;
                width: auto;
            }

            .add-room-container input[type="submit"]:hover {
                background-color: #218838;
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
                <div class="add-room-container">
                    <h2>Add New Room</h2>
                    <form action="createRoom" method="post">
                        <label for="roomID">Room ID:</label>
                        <input type="text" id="roomID" name="roomID" required>

                        <label for="roomName">Room Name:</label>
                        <input type="text" id="roomName" name="roomName" required>

                        <label for="level">Level:</label>
                        <input type="number" id="level" name="level" required>

                        <label for="roomType">Room Type:</label>
                        <input type="text" id="roomType" name="roomType" required>

                        <label for="capacity">Capacity:</label>
                        <input type="number" id="capacity" name="capacity" required>

                        <input type="submit" value="Add Room">
                    </form>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
