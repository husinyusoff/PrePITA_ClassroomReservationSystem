<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register Staff</title>
    <link rel="stylesheet" type="text/css" href="./styles.css">
    <style>
        .staff-register-container {
            background-color: white;
            padding: 40px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            text-align: center;
            max-width: 500px;
            width: 100%; /* Ensure it takes up the full width of its parent up to 500px */
            margin: 20px auto;
        }

        .staff-register-container h2 {
            margin-bottom: 20px;
            color: #4a4a4a;
        }

        .staff-register-container form {
            display: flex;
            flex-direction: column;
            align-items: center;
            width: 100%;
        }

        .staff-register-container label {
            text-align: left;
            width: 100%;
            margin-bottom: 5px;
        }

        .staff-register-container .form-group {
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            width: 100%;
            margin-bottom: 15px;
        }

        .staff-register-container input[type="text"],
        .staff-register-container input[type="password"] {
            width: 100%;
            padding: 10px;
            margin: 5px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            transition: border-color 0.3s;
            box-sizing: border-box;
        }

        .staff-register-container input[type="text"]:focus,
        .staff-register-container input[type="password"]:focus {
            border-color: #333;
        }

        .staff-register-container .radio-group {
            display: flex;
            justify-content: center;
            margin: 20px 0;
        }

        .staff-register-container .radio-group label {
            margin: 0 10px;
        }

        .staff-register-container .button-group {
            display: flex;
            justify-content: center;
            gap: 10px;
            width: 100%;
            margin-top: 20px;
        }

        .staff-register-container input[type="submit"],
        .staff-register-container .button {
            width: auto;
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            transition: background-color 0.3s;
            font-size: 16px;
            box-sizing: border-box;
        }

        .staff-register-container input[type="submit"]:hover,
        .staff-register-container .button:hover {
            background-color: #218838;
        }

        .staff-register-container .button.cancel {
            background-color: #dc3545;
        }

        .staff-register-container .button.cancel:hover {
            background-color: #c82333;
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
            <div class="staff-register-container">
                <h2>Register Staff</h2>
                <form action="staffRegister" method="post">
                    <div class="form-group">
                        <label for="Email">Email:</label>
                        <input type="text" name="email" placeholder="Email" required>
                    </div>
                    <div class="form-group">
                        <label for="Username">Username:</label>
                        <input type="text" name="username" placeholder="Username" required>
                    </div>
                    <div class="form-group">
                        <label for="Password">Password:</label>
                        <input type="password" name="password" placeholder="Password" required>
                    </div>
                    <div class="form-group">
                        <label for="fullname">Full Name:</label>
                        <input type="text" name="fullName" placeholder="Full Name" required>
                    </div>
                    <div class="form-group">
                        <label for="IcNumber">IC Number:</label>
                        <input type="text" name="icNumber" placeholder="IC Number" required>
                    </div>
                    <div class="form-group">
                        <label for="PhoneNumber">Phone Number:</label>
                        <input type="text" name="phoneNumber" placeholder="Phone Number" required>
                    </div>
                    <div class="form-group radio-group">
                        <label for="role">Role:</label>
                        <label><input type="radio" name="role" value="PPH" checked required> PPH</label>
                        <label><input type="radio" name="role" value="KPP" required> KPP</label>
                    </div>
                    <div class="button-group">
                        <input type="submit" value="Register">
                        <a href="manageStaff.jsp" class="button cancel">Cancel</a>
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
