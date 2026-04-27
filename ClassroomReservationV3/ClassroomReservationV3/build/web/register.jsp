<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
</head>
<body>
    <div class="header">
            <div class="logo-title">
                <img src="${pageContext.request.contextPath}/images/umt-logo.jpg" alt="UMT Logo" class="logo">
                <h1>CLASSROOM RESERVATION SYSTEM</h1>
            </div>
    </div>
    <div class="container">
        <div class="sidebar">
            <a href="login.jsp">Login</a>
            <a href="register.jsp">Register</a>
            <a href="#">Forgot Password</a>
        </div>
        <div class="content">
            <div class="login-container">
                <h2>Register</h2>
                <form action="${pageContext.request.contextPath}/register" method="post">
                    <input type="text" name="email" placeholder="Email" required>
                    <input type="text" name="username" placeholder="Username" required>
                    <input type="password" name="password" placeholder="Password" required>
                    <input type="text" name="fullName" placeholder="Full Name" required>
                    <input type="text" name="icNumber" placeholder="IC Number" required>
                    <input type="text" name="phoneNumber" placeholder="Phone Number" required>
                    <input type="submit" class="button" value="Sign up">
                </form>
            </div>
        </div>
    </div>
    <div class="footer">
        Footer
    </div>
</body>
</html>
