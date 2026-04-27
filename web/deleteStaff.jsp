<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Delete Staff</title>
        <link rel="stylesheet" type="text/css" href="styles.css">
        <style>
            .delete-staff-container {
                background-color: white;
                padding: 40px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                text-align: center;
                max-width: 500px;
                margin: 20px auto;
            }

            .delete-staff-container h2 {
                margin-bottom: 20px;
                color: #4a4a4a;
            }

            .delete-staff-container p {
                margin: 10px 0;
                font-size: 16px;
                color: #333;
            }

            .delete-staff-container .button {
                width: 100px; /* Set a fixed width */
                padding: 10px;
                margin: 10px 10px;
                background-color: #dc3545;
                color: white;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                text-align: center;
                text-decoration: none;
                transition: background-color 0.3s;
                font-size: 16px;
                display: inline-block; /* Ensure buttons are inline */
            }

            .delete-staff-container .button:hover {
                background-color: #c82333;
            }

            .delete-staff-container .back-button {
                background-color: #007bff;
            }

            .delete-staff-container .back-button:hover {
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
                <div class="delete-staff-container">
                    <h2>Delete Staff</h2>
                    <%
                        int staffID = Integer.parseInt(request.getParameter("staffID"));
                        String email = "", username = "", fullName = "", icNumber = "", phoneNumber = "";
                        try (Connection conn = All.DatabaseConnection.initializeDatabase()) {
                            String sql = "SELECT email, username, fullName, icNumber, phoneNumber, role FROM Staff WHERE staffID = ?";
                            PreparedStatement stmt = conn.prepareStatement(sql);
                            stmt.setInt(1, staffID);
                            ResultSet rs = stmt.executeQuery();
                            if (rs.next()) {
                                email = rs.getString("email");
                                username = rs.getString("username");
                                fullName = rs.getString("fullName");
                                icNumber = rs.getString("icNumber");
                                phoneNumber = rs.getString("phoneNumber");
                                role = rs.getString("role");
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>
                    <p><strong>Email:</strong> <%= email%></p>
                    <p><strong>Username:</strong> <%= username%></p>
                    <p><strong>Full Name:</strong> <%= fullName%></p>
                    <p><strong>IC Number:</strong> <%= icNumber%></p>
                    <p><strong>Phone Number:</strong> <%= phoneNumber%></p>
                    <p><strong>Role:</strong> <%= role%></p>
                    <form action="deleteStaff" method="post">
                        <input type="hidden" name="staffID" value="<%= staffID%>">
                        <p>Are you sure you want to delete this staff member?</p>
                        <input type="submit" class="button" value="Yes">
                        <a href="manageStaff.jsp" class="button back-button">Cancel</a>
                    </form>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
