<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Room List</title>
</head>
<body>
    <h2>Room List</h2>
    <table border="1">
        <tr>
            <th>#</th>
            <th>Room ID</th>
            <th>Room Name</th>
            <th>Level</th>
            <th>Room Type</th>
            <th>Edit</th>
            <th>Delete</th>
        </tr>
        <%
            int i = 1;
            ResultSet rs = (ResultSet) request.getAttribute("rooms");
            while (rs.next()) {
        %>
        <tr>
            <td><%= i++ %></td>
            <td><%= rs.getInt("roomID") %></td>
            <td><%= rs.getString("roomName") %></td>
            <td><%= rs.getInt("level") %></td>
            <td><%= rs.getString("roomType") %></td>
            <td><a href="editRoom.jsp?roomID=<%= rs.getInt("roomID") %>">Edit</a></td>
            <td><a href="deleteRoom?roomID=<%= rs.getInt("roomID") %>">Delete</a></td>
        </tr>
        <% } %>
    </table>
    <a href="newRoom.jsp">New Room</a>
</body>
</html>
