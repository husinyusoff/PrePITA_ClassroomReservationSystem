<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" type="text/css" href="./styles.css">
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
                <h2>Login</h2>
                <form action="login" method="post">
                    <input type="text" name="username" placeholder="Username" required>
                    <input type="password" name="password" placeholder="Password" required>
                    <input type="submit" class="button" value="Login">
                </form>
                <a href="register.jsp" class="button register">Register</a>
            </div>
        </div>
    </div>
    <div class="footer">
        Footer
    </div>
</body>
</html>
