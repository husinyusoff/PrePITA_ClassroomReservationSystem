<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Users</title>
    <link rel="stylesheet" type="text/css" href="./styles.css">
    <style>
        .manage-user-container {
            background-color: white;
            padding: 40px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            text-align: center;
            max-width: 1200px;
            margin: 20px auto;
        }

        .manage-user-container h2 {
            margin-bottom: 20px;
            color: #4a4a4a;
        }

        .manage-user-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        .manage-user-table th,
        .manage-user-table td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .manage-user-table th {
            background-color: #f4f4f4;
        }

        .manage-user-table tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .manage-user-table tr:hover {
            background-color: #f1f1f1;
        }

        .manage-user-container .edit-button,
        .manage-user-container .delete-button {
            color: #007bff;
            text-decoration: none;
            /*font-weight: bold;*/
        }

        .manage-user-container .delete-button {
            color: #dc3545;
        }

        .manage-user-container .edit-button:hover,
        .manage-user-container .delete-button:hover {
            text-decoration: underline;
        }

        .add-new-user-button {
            display: inline-block;
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: background-color 0.3s;
            font-size: 16px;
            margin-top: 20px;
        }

        .add-new-user-button:hover {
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
            <a href="viewReport.jsp">View Report</a>
            <a href="calendar.jsp">Calendar</a>
            <a href="logout.jsp">Logout</a>
        </div>
        <div class="content">
            <div class="manage-user-container">
                <h2>Manage Users</h2>
                <%
                    // Fetch user details
                    List<Map<String, String>> userList = new ArrayList<>();
                    try (Connection conn = All.DatabaseConnection.initializeDatabase()) {
                        String userQuery = "SELECT userID, email, username, fullName, icNumber, phoneNumber FROM Users";
                        try (PreparedStatement stmt = conn.prepareStatement(userQuery)) {
                            ResultSet rs = stmt.executeQuery();
                            while (rs.next()) {
                                Map<String, String> user = new HashMap<>();
                                user.put("userID", rs.getString("userID"));
                                user.put("email", rs.getString("email"));
                                user.put("username", rs.getString("username"));
                                user.put("fullName", rs.getString("fullName"));
                                user.put("icNumber", rs.getString("icNumber"));
                                user.put("phoneNumber", rs.getString("phoneNumber"));
                                userList.add(user);
                            }
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
                <table class="manage-user-table">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>User ID</th>
                            <th>Email</th>
                            <th>Username</th>
                            <th>Full Name</th>
                            <th>IC Number</th>
                            <th>Phone Number</th>
                            <th>Edit</th>
                            <th>Delete</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            int i = 1;
                            for (Map<String, String> user : userList) {
                        %>
                        <tr>
                            <td><%= i++%></td>
                            <td><%= user.get("userID")%></td>
                            <td><%= user.get("email")%></td>
                            <td><%= user.get("username")%></td>
                            <td><%= user.get("fullName")%></td>
                            <td><%= user.get("icNumber")%></td>
                            <td><%= user.get("phoneNumber")%></td>
                            <td><a class="edit-button" href="editUser.jsp?userID=<%= user.get("userID")%>">Edit</a></td>
                            <td><a class="delete-button" href="deleteUser.jsp?userID=<%= user.get("userID")%>">Delete</a></td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
                <a class="add-new-user-button" href="registerUser.jsp">Add New User</a>
            </div>
        </div>
    </div>
    <div class="footer">
        Footer
    </div>
</body>
</html>
