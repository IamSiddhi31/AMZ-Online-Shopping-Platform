
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login | AMZ</title>
    <link rel="stylesheet" href="/style.css">
</head>
<body>

    <nav>
        <h2>amz<span>.</span></h2>

        <div>
            <a href="/">Home</a>
            <a href="/register-page">Register</a>
        </div>
    </nav>

    <div class="login-container">

        <form action="verify-login" method="get">

            <h2>Welcome</h2>
            <p>Login to your AMZ account</p>

            <label>Username</label>
            <input type="text" name="username"
                   placeholder="Enter your username" required>

            <label>Password</label>
            <input type="password" name="password"
                   placeholder="Enter your password" required>

            <button type="submit">Login</button>

            <p class="register-link">
                Don't have an account?
                <a href="/register-page">Create Account</a>
            </p>

        </form>

    </div>

    <footer>
        <p>© 2026 AMZ Shopping. All Rights Reserved.</p>
    </footer>

</body>
</html>
