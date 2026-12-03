<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<!DOCTYPE html>
	<html>

	<head>
		<title>My Profile | AMZ</title>
		<link rel="stylesheet" href="/style.css">
	</head>

	<body>

		<!-- Navbar -->
		<nav class="account-nav">

			<h2>amz<span>.</span></h2>

			<a href="/home" class="back-store">← Back to store</a>

			<div class="account-nav-links">
				<!--a href="/profile">♙ Profile</a-->

				<a href="/logout">↪ Logout</a>
			</div>

		</nav>

		<main class="profile-main">

			<!-- Welcome Banner -->
			<section class="profile-banner">

				<div>
					<span class="banner-tag">YOUR AMZ ACCOUNT</span>
					<h1>Hello, ${customer.name}!</h1>
					<p>Your account details and shopping shortcuts, all in one place.</p>
				</div>

				<div class="banner-art">
					<div class="banner-circle">✳</div>
					<span class="banner-heart">♡</span>
				</div>

			</section>

			<!-- Shopping Shortcuts -->
			<section class="shopping-shortcuts">

				<a href="/my-cart" class="shortcut-card">

					<div class="shortcut-icon cart-bg">🛒</div>

					<div class="shortcut-info">
						<h3>My Cart</h3>
						<p>Pick up where you left off</p>
					</div>

					<span class="shortcut-arrow">→</span>

				</a>

				<a href="/my-wishlist" class="shortcut-card">

					<div class="shortcut-icon wishlist-bg">♡</div>

					<div class="shortcut-info">
						<h3>Wishlist</h3>
						<p>Your saved favourites</p>
					</div>

					<span class="shortcut-arrow">→</span>

				</a>

				<a href="/my-orders" class="shortcut-card">

					<div class="shortcut-icon orders-bg">▣</div>

					<div class="shortcut-info">
						<h3>My Orders</h3>
						<p>Track your purchases</p>
					</div>

					<span class="shortcut-arrow">→</span>

				</a>

			</section>

			<!-- Personal Details -->
			<section class="personal-details">

				<div class="details-heading">

					<div class="profile-avatar">A</div>

					<div>
						<span class="details-tag">ACCOUNT INFORMATION</span>
						<h2>Personal details</h2>
						<p>Keep your contact information up to date.</p>
					</div>

				</div>

				<div class="details-grid">

					<div class="profile-field">
						<label>Full name</label>
						<div class="field-value">
							${empty customer.name ? 'Your full name' : customer.name}
						</div>
					</div>

					<div class="profile-field">
						<label>Email address</label>
						<div class="field-value">
							${empty customer.email ? 'you@example.com' : customer.email}
						</div>
					</div>

					<div class="profile-field">
						<label>Phone number</label>
						<div class="field-value">
							${empty customer.mobile ? 'Add a phone number' : customer.mobile}
						</div>
					</div>

					<div class="profile-field">
						<label>Delivery address</label>
						<div class="field-value address-value">
							${empty customer.address ? 'Add your delivery address' : customer.address}
						</div>
					</div>

				</div>

				<div class="edit-details">
					<a href="/edit-profile" class="edit-details-btn">
						✎ Edit details
					</a>
				</div>

			</section>

		</main>

		<!-- Footer -->
		<footer class="account-footer">
			<p>© 2026 AMZ Shopping. All Rights Reserved.</p>
		</footer>

	</body>

	</html>