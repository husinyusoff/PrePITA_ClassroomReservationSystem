<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page session="true" %>
<%@ page import="java.sql.*, All.DatabaseConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Approve or Reject Booking</title>
    <link rel="stylesheet" type="text/css" href="./styles.css">
    <style>
        .approval-container-unique {
            background-color: white;
            padding: 40px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            width: 100%;
            max-width: 600px;
            margin: 20px auto;
            text-align: left;
        }

        .approval-container-unique h2 {
            margin-bottom: 20px;
            color: #4a4a4a;
            text-align: center;
        }

        .approval-container-unique label {
            display: inline-block;
            margin: 10px 0 5px;
            font-weight: bold;
        }

        .approval-container-unique .info-box {
            border: 1px solid #ccc;
            border-radius: 5px;
            padding: 10px;
            margin-bottom: 20px;
            background-color: #f9f9f9;
        }

        .approval-container-unique .info-box label {
            display: block;
            font-weight: normal;
            margin: 5px 0;
        }

        .approval-container-unique .info-box span {
            display: block;
            font-weight: bold;
            color: #333;
        }

        .approval-container-unique input[type="text"],
        .approval-container-unique input[type="date"],
        .approval-container-unique textarea {
            width: calc(100% - 20px);
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            transition: border-color 0.3s;
            box-sizing: border-box;
        }

        .approval-container-unique textarea {
            resize: vertical;
        }

        .button-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin: 20px 0;
        }

        .approval-container-unique input[type="submit"],
        .approval-container-unique .button-unique {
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

        .approval-container-unique input[type="submit"]:hover,
        .approval-container-unique .button-unique:hover {
            background-color: #218838;
        }

        .approval-container-unique .button-unique {
            background-color: #007bff;
        }

        .approval-container-unique .button-unique:hover {
            background-color: #0056b3;
        }

        .approval-container-unique .radio-group {
            display: flex;
            align-items: center;
            margin: 10px 0;
        }

        .approval-container-unique .radio-group label {
            margin: 0 10px 0 0;
        }

        .approval-container-unique input[type="radio"] {
            margin-right: 5px;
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
            <div class="approval-container-unique">
                <h2>Approve or Reject Booking</h2>
                <%
                    String bookingID = request.getParameter("bookingID");
                    Connection conn = null;
                    PreparedStatement stmt = null;
                    ResultSet rs = null;
                    try {
                        conn = DatabaseConnection.initializeDatabase();
                        String sql = "SELECT b.*, u.fullName, u.icNumber, u.phoneNumber, r.roomName, r.roomID FROM bookings b " +
                                     "JOIN users u ON b.userID = u.userID " +
                                     "JOIN rooms r ON b.roomID = r.roomID " +
                                     "WHERE b.bookingID = ?";
                        stmt = conn.prepareStatement(sql);
                        stmt.setString(1, bookingID);
                        rs = stmt.executeQuery();
                        if (rs.next()) {
                %>
                <div class="info-box">
                    <label>Full Name:</label> <span><%= rs.getString("fullName") %></span>
                    <label>IC Number:</label> <span><%= rs.getString("icNumber") %></span>
                    <label>Phone Number:</label> <span><%= rs.getString("phoneNumber") %></span>
                    <label>Room ID:</label> <span><%= rs.getString("roomID") %></span>
                    <label>Room Name:</label> <span><%= rs.getString("roomName") %></span>
                    <label>Event Name:</label> <span><%= rs.getString("eventName") %></span>
                    <label>PTJ/Faculty:</label> <span><%= rs.getString("ptjProgramme") %></span>
                    <label>Date:</label> <span><%= rs.getDate("date") %></span>
                    <label>Start Time:</label> <span><%= rs.getString("startTime") %></span>
                    <label>End Time:</label> <span><%= rs.getString("endTime") %></span>
                </div>
                <form action="processApproval" method="post">
                    <input type="hidden" name="bookingID" value="<%= bookingID %>">
                    <label for="status">Status:</label><br>
                    <div class="radio-group">
                        <input type="radio" name="status" value="approved" required> <label>Approve</label>
                        <input type="radio" name="status" value="rejected" required> <label>Reject</label>
                    </div>
                    <label for="comment">Comment:</label><br>
                    <textarea name="comment" id="comment" rows="4" cols="50"></textarea><br>
                    <div class="button-container">
                        <input type="submit" value="Submit">
                        <a href="manageBookings.jsp" class="button-unique">Cancel</a>
                    </div>
                </form>
                <%
                        } else {
                            out.println("Booking not found");
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    } finally {
                        if (rs != null) try { rs.close(); } catch (SQLException e) { }
                        if (stmt != null) try { stmt.close(); } catch (SQLException e) { }
                        if (conn != null) try { conn.close(); } catch (SQLException e) { }
                    }
                %>
            </div>
        </div>
    </div>
    <div class="footer">
        Footer
    </div>
</body>
</html>
