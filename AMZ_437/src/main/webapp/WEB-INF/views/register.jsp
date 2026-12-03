<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<!DOCTYPE html>
	<html>

	<head>
		<title>Register | AMZ</title>
		<link rel="stylesheet" href="/style.css">
	</head>

	<body>

		<!-- Navbar -->
		<nav>
			<h2>amz<span>.</span></h2>

			<div>
				<a href="/">Home</a>
				<a href="/login">Login</a>
			</div>
		</nav>

		<!-- Register Form -->
		<div class="register-container">

			<form action="/register">

				<h2>Create Account</h2>
				<p>Join AMZ and start shopping today!</p>

				<label>Full Name</label>
				<input type="text" name="name" placeholder="Enter your full name" required>

				<label>Email Address</label>
				<input type="email" name="email" placeholder="Enter your email" required>
				
				<label>Address</label>
				<textarea name="address" placeholder="Enter your full address" rows="3" required></textarea>


				<label>Mobile Number</label>
				<input type="tel" name="mobile" placeholder="Enter your mobile number" pattern="[0-9]{10}" required>

				<label>Username</label>
				<input type="text" name="username" placeholder="Choose a username" required>

				<label>Password</label>
				<input type="password" name="password" placeholder="Create a password" required>

				
				
				<button type="submit">Create Account</button>

				<p class="login-link">
					Already have an account?
					<a href="/login">Login Here</a>
				</p>

			</form>

		</div>

		<!-- Footer -->
		<footer>
			<p>© 2026 AMZ Shopping. All Rights Reserved.</p>
		</footer>

	</body>

	</html>