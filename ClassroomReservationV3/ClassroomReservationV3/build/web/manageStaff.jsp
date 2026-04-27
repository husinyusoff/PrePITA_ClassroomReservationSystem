<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Manage Staff</title>
        <link rel="stylesheet" type="text/css" href="./styles.css">
        <style>
            .manage-staff-container {
                background-color: white;
                padding: 40px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                text-align: center;
                max-width: 1200px;
                margin: 20px auto;
            }

            .manage-staff-container h2 {
                margin-bottom: 20px;
                color: black;
            }

            .manage-staff-table {
                width: 100%;
                border-collapse: collapse;
                margin-bottom: 20px;
            }

            .manage-staff-table th,
            .manage-staff-table td {
                padding: 10px;
                text-align: left;
                border-bottom: 1px solid #ddd;
            }

            .manage-staff-table th {
                background-color: #f4f4f4;
            }

            .manage-staff-table tr:nth-child(even) {
                background-color: #f9f9f9;
            }

            .manage-staff-table tr:hover {
                background-color: #f1f1f1;
            }

            .manage-staff-container .edit-button,
            .manage-staff-container .delete-button {
                color: #007bff;
                text-decoration: none;
                /*font-weight: bold;*/
            }

            .manage-staff-container .delete-button {
                color: #dc3545;
            }

            .manage-staff-container .edit-button:hover,
            .manage-staff-container .delete-button:hover {
                text-decoration: underline;
            }

            .add-new-staff-button {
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

            .add-new-staff-button:hover {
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
                <div class="manage-staff-container">
                    <h2>Manage Staff</h2>
                    <%
                        if (!"KPP".equals(role)) {
                            response.sendRedirect("staffDashboard.jsp");
                            return;
                        }

                        // Fetch staff details
                        List<Map<String, String>> staffList = new ArrayList<>();
                        try (Connection conn = All.DatabaseConnection.initializeDatabase()) {
                            String staffQuery = "SELECT * FROM Staff WHERE role != 'KPP'";
                            try (PreparedStatement stmt = conn.prepareStatement(staffQuery)) {
                                ResultSet rs = stmt.executeQuery();
                                while (rs.next()) {
                                    Map<String, String> staff = new HashMap<>();
                                    staff.put("staffID", rs.getString("staffID"));
                                    staff.put("email", rs.getString("email"));
                                    staff.put("username", rs.getString("username"));
                                    staff.put("fullName", rs.getString("fullName"));
                                    staff.put("icNumber", rs.getString("icNumber"));
                                    staff.put("phoneNumber", rs.getString("phoneNumber"));
                                    staff.put("role", rs.getString("role"));
                                    staffList.add(staff);
                                }
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>
                    <table class="manage-staff-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Staff ID</th>
                                <th>Email</th>
                                <th>Username</th>
                                <th>Full Name</th>
                                <th>IC Number</th>
                                <th>Phone Number</th>
                                <th>Role</th>
                                <th>Edit</th>
                                <th>Delete</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                int i = 1;
                                for (Map<String, String> staff : staffList) {
                            %>
                            <tr>
                                <td><%= i++%></td>
                                <td><%= staff.get("staffID")%></td>
                                <td><%= staff.get("email")%></td>
                                <td><%= staff.get("username")%></td>
                                <td><%= staff.get("fullName")%></td>
                                <td><%= staff.get("icNumber")%></td>
                                <td><%= staff.get("phoneNumber")%></td>
                                <td><%= staff.get("role")%></td>
                                <td><a class="edit-button" href="editStaff.jsp?staffID=<%= staff.get("staffID")%>">Edit</a></td>
                                <td><a class="delete-button" href="deleteStaff.jsp?staffID=<%= staff.get("staffID")%>">Delete</a></td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                    <a class="add-new-staff-button" href="registerStaff.jsp">Add New Staff</a>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
