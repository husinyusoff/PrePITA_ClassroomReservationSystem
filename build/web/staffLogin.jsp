<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Staff Login</title>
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
            <a href="staffLogin.jsp">Login</a>
<!--            <a href="registerStaff.jsp">Register</a>-->
            <a href="#">Forgot Password</a>
        </div>
        <div class="content">
            <div class="login-container">
                <h2>Staff Login</h2>
                <form action="staffLogin" method="post">
                    <input type="text" name="username" placeholder="Username" required>
                    <input type="password" name="password" placeholder="Password" required>
                    <input type="submit" value="Login">
                </form>
<!--                <a href="registerStaff.jsp" class="button register">Register</a>-->
            </div>
        </div>
    </div>
    <div class="footer">
        Footer
    </div>
</body>
</html>
