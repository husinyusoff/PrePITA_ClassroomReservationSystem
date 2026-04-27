<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit Staff</title>
        <link rel="stylesheet" type="text/css" href="styles.css">
        <style>
            .edit-staff-container {
                display: flex;
                flex-direction: column;
                align-items: center;
                background-color: white;
                padding: 40px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                max-width: 500px;
                width: 100%;
            }

            .edit-staff-container h2 {
                margin-bottom: 20px;
                color: #4a4a4a;
                text-align: center;
            }

            .edit-staff-container form {
                display: flex;
                flex-direction: column;
                width: 100%;
            }

            .edit-staff-container input[type="text"],
            .edit-staff-container input[type="password"],
            .edit-staff-container input[type="email"],
            .edit-staff-container select {
                width: 100%;
                padding: 10px;
                margin: 10px 0;
                border: 1px solid #ccc;
                border-radius: 5px;
                transition: border-color 0.3s;
                box-sizing: border-box;
            }

            .edit-staff-container input[type="text"]:focus,
            .edit-staff-container input[type="password"]:focus,
            .edit-staff-container input[type="email"]:focus,
            .edit-staff-container select:focus {
                border-color: #007bff;
            }

            .button-container {
                display: flex;
                justify-content: center;
                gap: 20px;
                margin: 20px 0;
            }

            .edit-staff-container input[type="submit"],
            .edit-staff-container .button {
                width: 120px;
                padding: 10px;
                background-color: #28a745;
                color: white;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                text-align: center;
                display: inline-block;
                text-decoration: none;
                transition: background-color 0.3s;
                font-size: 14px;
                box-sizing: border-box;
            }

            .edit-staff-container input[type="submit"]:hover,
            .edit-staff-container .button:hover {
                background-color: #218838;
            }

            .edit-staff-container .back-button {
                background-color: #007bff;
            }

            .edit-staff-container .back-button:hover {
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
                <div class="edit-staff-container">
                    <h2>Edit Staff</h2>
                    <%
                        Integer staffID = Integer.parseInt(request.getParameter("staffID"));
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
                    <form action="updateStaff" method="post">
                        <input type="hidden" name="staffID" value="<%= staffID%>">
                        <label for="email">Email:</label>
                        <input type="text" id="email" name="email" value="<%= email%>" required>

                        <label for="username">Username:</label>
                        <input type="text" id="username" name="username" value="<%= username%>" required>

                        <label for="fullName">Full Name:</label>
                        <input type="text" id="fullName" name="fullName" value="<%= fullName%>" required>

                        <label for="icNumber">IC Number:</label>
                        <input type="text" id="icNumber" name="icNumber" value="<%= icNumber%>" required>

                        <label for="phoneNumber">Phone Number:</label>
                        <input type="text" id="phoneNumber" name="phoneNumber" value="<%= phoneNumber%>" required>

                        <label for="role">Role:</label>
                        <select id="role" name="role" required>
                            <option value="PPH" <%= "PPH".equals(role) ? "selected" : ""%>>PPH</option>
                            <option value="KPP" <%= "KPP".equals(role) ? "selected" : ""%>>KPP</option>
                        </select>

                        <div class="button-container">
                            <input type="submit" value="Update">
                            <a href="manageStaff.jsp" class="button back-button">Back</a>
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
