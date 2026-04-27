<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Home</title>
    <style>
        .top-right {
            position: absolute;
            top: 10px;
            right: 10px;
        }
        .button {
            margin-left: 10px;
            padding: 10px;
            background-color: #4CAF50;
            color: white;
            border: none;
            cursor: pointer;
            text-align: center;
        }
        .button:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <h1>Welcome to the Classroom Reservation System</h1>
    <div class="top-right">
        <button class="button" onclick="window.location.href='login.jsp'">User Login</button>
        <button class="button" onclick="window.location.href='staffLogin.jsp'">Staff Login</button>
    </div>
</body>
</html>
