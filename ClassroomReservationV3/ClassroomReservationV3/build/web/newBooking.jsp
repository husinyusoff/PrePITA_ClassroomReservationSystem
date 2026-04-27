<%@page import="com.google.gson.Gson"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="All.DatabaseConnection"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.ArrayList"%>

<!DOCTYPE html>

<head>
    <title>New Booking</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
</head>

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
        <div class="new-booking-form-container">
            <h2>New Booking</h2>
            <%
                if (session == null || session.getAttribute("username") == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }

                List<Map<String, String>> rooms = new ArrayList<>();

                try (Connection conn = DatabaseConnection.initializeDatabase()) {
                    String roomQuery = "SELECT roomID, roomType, level, capacity FROM Rooms";
                    try (PreparedStatement stmt = conn.prepareStatement(roomQuery)) {
                        ResultSet rs = stmt.executeQuery();
                        while (rs.next()) {
                            Map<String, String> room = new HashMap<>();
                            room.put("roomID", rs.getString("roomID"));
                            room.put("roomType", rs.getString("roomType"));
                            room.put("level", rs.getString("level"));
                            room.put("capacity", rs.getString("capacity"));
                            rooms.add(room);
                        }
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }

                Gson gson = new Gson();
                String roomsJson = gson.toJson(rooms);
            %>
            <form action="createBooking" method="post">
                <label for="roomType">Type of Room:</label>
                <select name="roomType" id="roomType" required>
                    <option value="">Select Room Type</option>
                </select><br>

                <label for="level">Level:</label>
                <select name="level" id="level" required>
                    <option value="">Select Level</option>
                </select><br>

                <label for="capacity">Capacity:</label>
                <select name="capacity" id="capacity" required>
                    <option value="">Select Capacity</option>
                </select><br>

                <label for="roomID">Room ID:</label>
                <select name="roomID" id="roomID" required>
                    <option value="">Select Room ID</option>
                </select><br>

                <label for="eventName">Event Name:</label>
                <input type="text" name="eventName" id="eventName" required><br>

                <label for="ptjProgramme">PTJ/Programme:</label>
                <input type="text" name="ptjProgramme" id="ptjProgramme" required><br>

                <label for="date">Date:</label>
                <input type="date" name="date" id="date" required>
                <label for="startTime">Start Time:</label>
                <select name="startTime" id="startTime" required>
                    <option value="">Select Start Time</option>
                    <option value="08:00">08:00</option>
                    <option value="09:00">09:00</option>
                    <option value="10:00">10:00</option>
                    <option value="11:00">11:00</option>
                    <option value="12:00">12:00</option>
                    <option value="13:00">13:00</option>
                    <option value="14:00">14:00</option>
                    <option value="15:00">15:00</option>
                    <option value="16:00">16:00</option>
                    <option value="17:00">17:00</option>
                    <option value="18:00">18:00</option>
                    <option value="19:00">19:00</option>
                    <option value="20:00">20:00</option>
                    <option value="21:00">21:00</option>
                    <option value="22:00">22:00</option>
                </select><br>

                <label for="endTime">End Time:</label>
                <select name="endTime" id="endTime" required>
                    <option value="">Select End Time</option>
                    <option value="08:00">08:00</option>
                    <option value="09:00">09:00</option>
                    <option value="10:00">10:00</option>
                    <option value="11:00">11:00</option>
                    <option value="12:00">12:00</option>
                    <option value="13:00">13:00</option>
                    <option value="14:00">14:00</option>
                    <option value="15:00">15:00</option>
                    <option value="16:00">16:00</option>
                    <option value="17:00">17:00</option>
                    <option value="18:00">18:00</option>
                    <option value="19:00">19:00</option>
                    <option value="20:00">20:00</option>
                    <option value="21:00">21:00</option>
                    <option value="22:00">22:00</option>
                    <option value="23:00">23:00</option>
                </select><br>

                <input type="submit" class="button" value="Submit" >
                <input type="reset" class="button" value="Reset" style="background-color: #d9534f">
            </form>
        </div>
    </div>
</div>
<div class="footer">
    Footer
</div>

<script>
    const rooms = <%= roomsJson%>;

    const roomTypeSelect = document.getElementById('roomType');
    const levelSelect = document.getElementById('level');
    const capacitySelect = document.getElementById('capacity');
    const roomIDSelect = document.getElementById('roomID');
    const startTimeSelect = document.getElementById('startTime');
    const endTimeSelect = document.getElementById('endTime');
    const dateInput = document.getElementById('date');

    const today = new Date().toISOString().split('T')[0];
    dateInput.setAttribute('min', today);

    const roomTypes = [...new Set(rooms.map(room => room.roomType))];
    roomTypes.forEach(type => {
        const option = document.createElement('option');
        option.value = type;
        option.textContent = type;
        roomTypeSelect.appendChild(option);
    });

    roomTypeSelect.addEventListener('change', function () {
        const roomType = this.value;
        levelSelect.innerHTML = '<option value="">Select Level</option>';
        capacitySelect.innerHTML = '<option value="">Select Capacity</option>';
        roomIDSelect.innerHTML = '<option value="">Select Room ID</option>';

        const levels = [...new Set(rooms.filter(room => room.roomType === roomType).map(room => room.level))];
        levels.forEach(level => {
            const option = document.createElement('option');
            option.value = level;
            option.textContent = level;
            levelSelect.appendChild(option);
        });
    });

    levelSelect.addEventListener('change', function () {
        const roomType = roomTypeSelect.value;
        const level = this.value;
        capacitySelect.innerHTML = '<option value="">Select Capacity</option>';
        roomIDSelect.innerHTML = '<option value="">Select Room ID</option>';

        const capacities = [...new Set(rooms.filter(room => room.roomType === roomType && room.level === level).map(room => room.capacity))];
        capacities.forEach(capacity => {
            const option = document.createElement('option');
            option.value = capacity;
            option.textContent = capacity;
            capacitySelect.appendChild(option);
        });
    });

    capacitySelect.addEventListener('change', function () {
        const roomType = roomTypeSelect.value;
        const level = levelSelect.value;
        const capacity = this.value;
        roomIDSelect.innerHTML = '<option value="">Select Room ID</option>';

        const roomIDs = rooms.filter(room => room.roomType === roomType && room.level === level && room.capacity === capacity);
        roomIDs.forEach(room => {
            const option = document.createElement('option');
            option.value = room.roomID;
            option.textContent = room.roomID;
            roomIDSelect.appendChild(option);
        });
    });

    function populateTimeSelect(selectElement, startHour, endHour) {
        const times = ["08:00", "09:00", "10:00", "11:00", "12:00", "13:00", "14:00", "15:00", "16:00", "17:00", "18:00", "19:00", "20:00", "21:00", "22:00", "23:00"];
        selectElement.innerHTML = '<option value="">Select Time</option>';
        times.forEach(time => {
            const [hour] = time.split(':');
            if (parseInt(hour, 10) >= startHour && parseInt(hour, 10) <= endHour) {
                const option = document.createElement('option');
                option.value = time;
                option.textContent = time;
                selectElement.appendChild(option);
            }
        });
    }

    dateInput.addEventListener('change', function () {
        const selectedDate = new Date(this.value);
        const currentDate = new Date();
        if (selectedDate.toDateString() === currentDate.toDateString()) {
            const currentHour = currentDate.getHours();
            populateTimeSelect(startTimeSelect, currentHour + 1, 22);
        } else {
            populateTimeSelect(startTimeSelect, 8, 22);
        }
    });

    startTimeSelect.addEventListener('change', function () {
        const startTime = this.value;
        const startHour = parseInt(startTime.split(':')[0], 10);
        populateTimeSelect(endTimeSelect, startHour + 1, 23);
    });

    // Initialize time selects
    populateTimeSelect(startTimeSelect, 8, 22);
    populateTimeSelect(endTimeSelect, 8, 23);
</script>
