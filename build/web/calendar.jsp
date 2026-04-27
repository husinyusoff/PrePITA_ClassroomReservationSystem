<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, Staff.Booking" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Booking Calendar</title>
        <link rel="stylesheet" type="text/css" href="styles.css">
        <style>
            .calendar-container {
                background-color: white;
                padding: 20px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                width: 100%;
                max-width: 1200px;
                margin: 20px auto;
                text-align: center;
                overflow-x: auto; /* Added to allow horizontal scrolling */
            }

            .calendar-container h2 {
                color: #4a4a4a;
                text-align: center;
            }

            table.calendar {
                width: 100%;
                border-collapse: collapse;
            }

            table.calendar th, table.calendar td {
                border: 1px solid #dddddd;
                text-align: center;
                padding: 8px;
                vertical-align: top;
                height: 60px; /* Adjust this height as needed */
                min-width: 100px;
            }

            table.calendar th {
                background-color: #f2f2f2;
            }

            .approved-booking {
                background-color: #ffdd57;
            }

            .new-booking {
                background-color: #ffff99;
            }

            .event {
                padding: 5px;
                margin: 2px;
            }

            .nav-buttons {
                text-align: center;
                margin: 20px 0;
                display: flex;
                justify-content: center;
                align-items: center;
            }

            .nav-buttons button, .nav-buttons span {
                padding: 10px;
                margin: 0 5px;
                font-size: 16px;
            }

            .legend {
                text-align: center;
                margin: 20px 0;
            }

            .legend-item {
                display: inline-block;
                margin: 0 10px;
            }

            .legend-color {
                display: inline-block;
                width: 20px;
                height: 20px;
                margin-right: 5px;
                vertical-align: middle;
            }
        </style>
        <script>
            function navigate(monthOffset) {
                const currentMonth = parseInt(document.getElementById('currentMonth').value);
                const currentYear = parseInt(document.getElementById('currentYear').value);

                let newMonth = currentMonth + monthOffset;
                let newYear = currentYear;

                if (newMonth > 12) {
                    newMonth = 1;
                    newYear++;
                } else if (newMonth < 1) {
                    newMonth = 12;
                    newYear--;
                }

                document.getElementById('currentMonth').value = newMonth;
                document.getElementById('currentYear').value = newYear;

                document.getElementById('calendarForm').submit();
            }
        </script>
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
                    if ("KPP".equals(role)) {
                %>
                <a href="staffDashboard.jsp">Dashboard</a>
                <a href="manageProfile.jsp">Manage Profile</a>
                <a href="manageBookings.jsp">Manage Bookings</a>
                <a href="manageRooms.jsp">Manage Rooms</a>
                <a href="manageStaff.jsp">Manage Staff</a>
                 <a href="viewReport.jsp">View Report</a>
                <%
                } else if ("PPH".equals(role)) {
                %>
                <a href="staffDashboard.jsp">Dashboard</a>
                <a href="manageProfile.jsp">Manage Profile</a>
                <a href="manageBookings.jsp">Manage Bookings</a>
                <a href="listOfRooms.jsp">List of Rooms</a>
                <a href="manageUser.jsp">Manage User</a>
                <%
                } else {
                %>
                <a href="userDashboard.jsp">Dashboard</a>
                <a href="manageProfile.jsp">Manage Profile</a>
                <a href="bookingList.jsp">Booking List</a>
                <a href="listOfRooms.jsp">List of Rooms</a>
                <%
                    }
                %>

                <a href="calendar.jsp">Calendar</a>
                <a href="logout.jsp">Logout</a>
            </div>
            <div class="content">
                <div class="calendar-container">
                    <h2>Booking Calendar</h2>
                    <p>Please click the << >> button to start</p>
                    <div class="nav-buttons">
                        <%
                            int currentMonth = request.getParameter("month") != null ? Integer.parseInt(request.getParameter("month")) : Calendar.getInstance().get(Calendar.MONTH) + 1;
                            int currentYear = request.getParameter("year") != null ? Integer.parseInt(request.getParameter("year")) : Calendar.getInstance().get(Calendar.YEAR);
                        %>
                        <form id="calendarForm" method="get" action="bookingCalendar">
                            <input type="hidden" id="currentMonth" name="month" value="<%= currentMonth%>">
                            <input type="hidden" id="currentYear" name="year" value="<%= currentYear%>">
                            <input type="hidden" name="jsessionid" value="<%= session.getId()%>">
                            <button type="button" onclick="navigate(-1)">&lt;&lt;</button>
                            <span><%= new java.text.SimpleDateFormat("MMMM yyyy").format(new java.util.GregorianCalendar(currentYear, currentMonth - 1, 1).getTime())%></span>
                            <button type="button" onclick="navigate(1)">&gt;&gt;</button>
                        </form>
                    </div>
                    <%
                        Calendar calendar = Calendar.getInstance();
                        int month = currentMonth - 1;
                        int year = currentYear;

                        calendar.set(Calendar.MONTH, month);
                        calendar.set(Calendar.YEAR, year);
                        calendar.set(Calendar.DAY_OF_MONTH, 1);

                        int firstDayOfWeek = calendar.get(Calendar.DAY_OF_WEEK);
                        int daysInMonth = calendar.getActualMaximum(Calendar.DAY_OF_MONTH);

                        List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
                        if (bookings == null) {
                            bookings = new ArrayList<>();
                        }
                        Map<Integer, List<Booking>> bookingsMap = new HashMap<>();
                        for (Booking booking : bookings) {
                            calendar.setTime(booking.getDate());
                            int day = calendar.get(Calendar.DAY_OF_MONTH);
                            if (!bookingsMap.containsKey(day)) {
                                bookingsMap.put(day, new ArrayList<Booking>());
                            }
                            bookingsMap.get(day).add(booking);
                        }
                    %>

                    <table class="calendar">
                        <thead>
                            <tr>
                                <th>Sunday</th>
                                <th>Monday</th>
                                <th>Tuesday</th>
                                <th>Wednesday</th>
                                <th>Thursday</th>
                                <th>Friday</th>
                                <th>Saturday</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                int day = 1;
                                for (int i = 0; i < 6; i++) { // 6 weeks
                                    if (day > daysInMonth)
                                        break;
                            %>
                            <tr>
                                <% for (int j = 1; j <= 7; j++) { %>
                                <td>
                                    <% if ((i == 0 && j < firstDayOfWeek) || day > daysInMonth) { %>
                                    &nbsp;
                                    <% } else {%>
                                    <strong><%= day%></strong>
                                    <div>
                                        <%
                                            List<Booking> dayBookings = bookingsMap.get(day);
                                            if (dayBookings != null) {
                                                for (Booking booking : dayBookings) {
                                        %>
                                        <div class="event <%= "approved".equals(booking.getStatus()) ? "approved-booking" : "new-booking"%>">
                                            <strong><%= booking.getEventName()%></strong><br>
                                            <%= booking.getPtjProgramme()%><br>
                                            <%= new java.text.SimpleDateFormat("HH:mm").format(booking.getStartTime())%> - <%= new java.text.SimpleDateFormat("HH:mm").format(booking.getEndTime())%>
                                        </div>
                                        <%
                                                }
                                            }
                                        %>
                                    </div>
                                    <%
                                            day++;
                                        }
                                    %>
                                </td>
                                <% } %>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                    <div class="legend">
                        <div class="legend-item">
                            <div class="legend-color" style="background-color: #ffdd57;"></div>
                            Approved Booking
                        </div>
                        <div class="legend-item">
                            <div class="legend-color" style="background-color: #ffff99;"></div>
                            Pending Approval
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="footer">
            Footer
        </div>
    </body>
</html>
