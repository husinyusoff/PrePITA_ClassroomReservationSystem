<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Manage Profile</title>
        <link rel="stylesheet" type="text/css" href="styles.css">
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
                <div class="profile-container">
                    <h2>Manage Profile</h2>
                    <%
                        Integer userID = (Integer) session.getAttribute("userID");
                        Integer staffID = (Integer) session.getAttribute("staffID");
                        if (userID == null && staffID == null) {
                            response.sendRedirect("index.jsp"); // Redirect to login if neither userID nor staffID is found
                            return;
                        }
                    %>
                    <div class="profile-info">
                        <%
                            if ("KPP".equals(role) || "PPH".equals(role)) {
                        %>
                        <p><strong>Staff ID:</strong> <span>${sessionScope.staffID}</span></p>
                        <%
                        } else {
                        %>
                        <p><strong>User ID:</strong> <span>${sessionScope.userID}</span></p>
                        <%
                            }
                        %>
                        <p><strong>User Name:</strong> <span>${sessionScope.username}</span></p>
                        <p><strong>Full Name:</strong> <span>${sessionScope.fullName}</span></p>
                        <p><strong>Email:</strong> <span>${sessionScope.email}</span></p>
                        <p><strong>IC Number:</strong> <span>${sessionScope.icNumber}</span></p>
                        <p><strong>Phone Number:</strong> <span>${sessionScope.phoneNumber}</span></p>
                    </div>
                    <div class="profile-actions">
                        <form action="editProfile.jsp" method="get">
                            <input type="submit" value="Edit Profile" class="button">
                        </form>
                        <form action="deleteAccount.jsp" method="get">
                            <input type="submit" value="Delete Account" class="button" style="background-color: #d9534f">
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
