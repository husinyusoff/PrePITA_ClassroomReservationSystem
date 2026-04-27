<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Register User</title>
        <link rel="stylesheet" type="text/css" href="./styles.css">
        <style>
            .register-container {
                background-color: white;
                padding: 40px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                text-align: left;
                max-width: 500px; /* Set the same width as the "Edit Staff" form */
                margin: 20px auto;
            }

            .register-container h2 {
                margin-bottom: 20px;
                color: #4a4a4a;
                text-align: center;
            }

            .register-container input[type="text"],
            .register-container input[type="email"],
            .register-container input[type="password"] {
                width: 100%;
                padding: 10px;
                margin-bottom: 20px;
                border: 1px solid #ddd;
                border-radius: 5px;
                box-sizing: border-box;
            }

            .register-container input[type="submit"],
            .register-container a.button {
                width: 200px;
                padding: 10px;
                margin: 10px auto; /* Center the button */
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

            .register-container input[type="submit"]:hover,
            .register-container a.button:hover {
                background-color: #218838;
            }

            .register-container a.button.cancel {
                background-color: #007bff;
            }

            .register-container a.button.cancel:hover {
                background-color: #0056b3;
            }

            .register-container .button-group {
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
                    if ("KPP".equals(role) || "PPH".equals(role)) {
                %>
                <a href="staffDashboard.jsp">Dashboard</a>
                <a href="manageProfile.jsp">Manage Profile</a>
                <a href="manageBookings.jsp">Manage Bookings</a>
                <a href="manageRooms.jsp">Manage Rooms</a>
                <a href="manageStaff.jsp">Manage Staff</a>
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
                <a href="manageStaff.jsp">Manage Staff</a>
                <%
                } else if ("PPH".equals(role)) {
                %>
                <a href="manageUser.jsp">Manage User</a>
                <%
                    }
                %>
            <a href="calendar.jsp">Calendar</a>
            <a href="logout.jsp">Logout</a>
            </div>
            <div class="content">
                <div class="register-container">
                    <h2>Register User</h2>
                    <form action="registerUser" method="post">
                        <input type="text" name="email" placeholder="Email" required>
                        <input type="text" name="username" placeholder="Username" required>
                        <input type="password" name="password" placeholder="Password" required>
                        <input type="text" name="fullName" placeholder="Full Name" required>
                        <input type="text" name="icNumber" placeholder="IC Number" required>
                        <input type="text" name="phoneNumber" placeholder="Phone Number" required>
                        <div class="button-group">
                            <input type="submit" value="Register">
                            <a href="manageUser.jsp" class="button cancel">Cancel</a>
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
