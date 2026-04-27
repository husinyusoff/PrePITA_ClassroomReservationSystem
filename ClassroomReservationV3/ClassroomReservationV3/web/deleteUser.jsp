<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Delete User</title>
        <link rel="stylesheet" type="text/css" href="./styles.css">
        <style>
            .delete-user-container {
                background-color: white;
                padding: 40px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                text-align: center;
                max-width: 500px;
                margin: 20px auto;
            }

            .delete-user-container h2 {
                margin-bottom: 20px;
                color: #4a4a4a;
            }

            .delete-user-container p {
                margin: 10px 0;
                color: #333;
            }

            .delete-user-container form {
                margin-top: 20px;
            }

            .delete-user-container input[type="submit"],
            .delete-user-container a {
                display: inline-block;
                padding: 10px 20px;
                text-decoration: none;
                border-radius: 5px;
                transition: background-color 0.3s;
                font-size: 16px;
                margin: 10px 5px;
            }

            .delete-user-container input[type="submit"] {
                background-color: #dc3545;
                color: white;
                border: none;
                cursor: pointer;
            }

            .delete-user-container input[type="submit"]:hover {
                background-color: #c82333;
            }

            .delete-user-container a {
                background-color: #007bff;
                color: white;
            }

            .delete-user-container a:hover {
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
                <div class="delete-user-container">
                    <h2>Delete User</h2>
                    <%
                        int userID = Integer.parseInt(request.getParameter("userID"));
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
                    <p><strong>Email:</strong> <%= email%></p>
                    <p><strong>Username:</strong> <%= username%></p>
                    <p><strong>Full Name:</strong> <%= fullName%></p>
                    <p><strong>IC Number:</strong> <%= icNumber%></p>
                    <p><strong>Phone Number:</strong> <%= phoneNumber%></p>
                    <p>Are you sure you want to delete this user?</p>
                    <form action="deleteUser" method="post">
                        <input type="hidden" name="userID" value="<%= userID%>">
                        <input type="submit" value="Yes">
                        <a href="manageUser.jsp">Cancel</a>
                    </form>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
