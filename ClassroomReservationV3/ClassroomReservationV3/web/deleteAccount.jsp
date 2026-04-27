<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Delete Account</title>
        <link rel="stylesheet" type="text/css" href="./styles.css">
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
                <div class="delete-container">
                    <h2>Delete Account</h2>
                    <%
                        Integer userID = (Integer) session.getAttribute("userID");
                        Integer staffID = (Integer) session.getAttribute("staffID");
                        if (userID == null && staffID == null) {
                            response.sendRedirect("index.jsp"); // Redirect to login if neither userID nor staffID is found
                            return;
                        }
                    %>
                    <form action="deleteAccount" method="post" class="delete-form">
                        <label for="icNumber">IC Number:</label>
                        <input type="text" id="icNumber" name="icNumber" required><br>

                        <label for="password">Password:</label>
                        <input type="password" id="password" name="password" required><br>

                        <input type="submit" value="Delete" class="button">
                        <a href="manageProfile.jsp" style="padding: 10px 20px; background-color: #007bff;color: white;text-decoration: none;border-radius: 5px;transition: background-color 0.3s;margin-top: 20px;border: none;cursor: pointer;font-size: 16px;align-self: center;">Cancel</a>
                    </form>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
