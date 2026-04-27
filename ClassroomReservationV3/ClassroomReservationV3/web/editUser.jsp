<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit User</title>
        <link rel="stylesheet" type="text/css" href="styles.css">
        <style>

            .edit-user-container {
                background-color: white;
                padding: 40px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                text-align: left;
                max-width: 500px; /* Set the same width as the "Edit Staff" form */
                margin: 20px auto;
            }

            .edit-user-container h2 {
                margin-bottom: 20px;
                color: #4a4a4a;
                text-align: center;
            }

            .edit-user-container label {
                display: block;
                margin-bottom: 5px;
                font-weight: bold;
                color: #333;
            }

            .edit-user-container input[type="text"],
            .edit-user-container input[type="email"] {
                width: 100%;
                padding: 10px;
                margin-bottom: 20px;
                border: 1px solid #ddd;
                border-radius: 5px;
                box-sizing: border-box;
            }

            .edit-user-container input[type="submit"],
            .edit-user-container a.button {
                width: 200px;
                padding: 10px;
                margin: 10px 50px; /* Center the button */
                background-color: #28a745;
                color: white;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                text-align: center;
                display: inline-block;
                text-decoration: none;
                transition: background-color 0.3s;
                font-size: 16px; /* Explicit font size */
                box-sizing: border-box; /* Ensures padding and border are included in width */
            }

            .edit-user-container input[type="submit"]:hover,
            .edit-user-container a.button:hover {
                background-color: #218838;
            }

            .edit-user-container a.button {
                background-color: #007bff;
            }

            .edit-user-container a.button:hover {
                background-color: #0056b3;
            }

            .edit-user-container .button-group {
                display: flex;
                justify-content: space-between;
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
                    if ("PPH".equals(role)) {
                %>
                <a href="staffDashboard.jsp">Dashboard</a>
                <a href="manageProfile.jsp">Manage Profile</a>
                <a href="manageBookings.jsp">Manage Bookings</a>
                <a href="listOfRooms.jsp">List of Rooms</a>
                <a href="manageUser.jsp">Manage User</a>
                <%
                    }
                %>
            <a href="calendar.jsp">Calendar</a>
            <a href="logout.jsp">Logout</a>
            </div>
            <div class="content">
                <div class="edit-user-container">
                    <h2>Edit User</h2>
                    <%
                        Integer userID = Integer.parseInt(request.getParameter("userID"));
                        String email = "", username = "", fullName = "", icNumber = "", phoneNumber = "";
                        try (Connection conn = All.DatabaseConnection.initializeDatabase()) {
                            String sql = "SELECT email, username, fullName, icNumber, phoneNumber FROM Users WHERE userID = ?";
                            PreparedStatement stmt = conn.prepareStatement(sql);
                            stmt.setInt(1, userID);
                            ResultSet rs = stmt.executeQuery();
                            if (rs.next()) {
                                email = rs.getString("email");
                                username = rs.getString("username");
                                fullName = rs.getString("fullName");
                                icNumber = rs.getString("icNumber");
                                phoneNumber = rs.getString("phoneNumber");
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>
                    <form action="editUser" method="post">
                        <input type="hidden" name="userID" value="<%= userID%>">
                        <label for="email">Email:</label>
                        <input type="email" id="email" name="email" value="<%= email%>" required>

                        <label for="username">Username:</label>
                        <input type="text" id="username" name="username" value="<%= username%>" required>

                        <label for="fullName">Full Name:</label>
                        <input type="text" id="fullName" name="fullName" value="<%= fullName%>" required>

                        <label for="icNumber">IC Number:</label>
                        <input type="text" id="icNumber" name="icNumber" value="<%= icNumber%>" required>

                        <label for="phoneNumber">Phone Number:</label>
                        <input type="text" id="phoneNumber" name="phoneNumber" value="<%= phoneNumber%>" required>

                        <div class="button-group">
                            <input type="submit" value="Update">
                            <a href="manageUser.jsp" class="button">Back</a>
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
