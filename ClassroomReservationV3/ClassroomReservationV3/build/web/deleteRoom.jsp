<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Delete Room</title>
        <link rel="stylesheet" type="text/css" href="styles.css">
        <style>
            .delete-room-container {
                background-color: white;
                padding: 40px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                text-align: center;
                max-width: 500px;
                margin: 20px auto;
            }

            .delete-room-container h2 {
                margin-bottom: 20px;
                color: #4a4a4a;
            }

            .delete-room-container p {
                margin: 10px 0;
                font-size: 16px;
            }

            .delete-room-container .button {
                padding: 10px 20px;
                background-color: #d9534f;
                color: white;
                text-decoration: none;
                border-radius: 5px;
                transition: background-color 0.3s;
                margin: 10px;
                border: none;
                cursor: pointer;
                font-size: 16px;
            }

            .delete-room-container .button:hover {
                background-color: darkred;
            }

            .delete-room-container .button.cancel {
                background-color: #007bff;
            }

            .delete-room-container .button.cancel:hover {
                background-color: darkblue;
            }

            .button-container {
                display: flex;
                justify-content: center;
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
                <div class="delete-room-container">
                    <h2>Delete Room</h2>
                    <form action="deleteRoom" method="post">
                        <p>Are you sure you want to delete the following room?</p>
                        <p><strong>Room ID:</strong> <%= request.getAttribute("roomID")%></p>
                        <p><strong>Room Name:</strong> <%= request.getAttribute("roomName")%></p>
                        <p><strong>Level:</strong> <%= request.getAttribute("level")%></p>
                        <p><strong>Room Type:</strong> <%= request.getAttribute("roomType")%></p>
                        <p><strong>Capacity:</strong> <%= request.getAttribute("capacity")%></p>
                        <input type="hidden" name="roomID" value="<%= request.getAttribute("roomID")%>">
                        <div class="button-container">
                            <input type="submit" class="button" value="Yes">
                            <a href="manageRooms.jsp" class="button cancel">Cancel</a>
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
