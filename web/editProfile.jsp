<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit Profile</title>
        <link rel="stylesheet" type="text/css" href="./styles.css">
    </head>
    <body>
        <%
            Integer userID = (Integer) session.getAttribute("userID");
            Integer staffID = (Integer) session.getAttribute("staffID");
            if (userID == null && staffID == null) {
                response.sendRedirect("login.jsp"); // Redirect to login if neither userID nor staffID is found
                return;
            }
        %>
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
                <div class="profile-container">
                    <h2>Edit Profile</h2>

                    <form action="updateProfile" method="post" class="edit-form">
                        <label for="fullname">Full Name:</label>
                        <input type="text" id="fullName" name="fullName" value="${sessionScope.fullName}" required><br>

                        <label for="email">Email:</label>
                        <input type="text" id="email" name="email" value="${sessionScope.email}" required><br>

                        <label for="icNumber">IC Number:</label>
                        <input type="text" id="icNumber" name="icNumber" value="${sessionScope.icNumber}" required><br>

                        <label for="phoneNumber">Phone Number:</label>
                        <input type="text" id="phoneNumber" name="phoneNumber" value="${sessionScope.phoneNumber}" required><br>

                        <label for="password">Password:</label>
                        <input type="password" id="password" name="password" placeholder="Enter new password if you want to change"><br>

                        <input type="submit" value="Update" class="button back-button">
                    </form>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
