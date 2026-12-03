
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile | AMZ</title>
    <link rel="stylesheet" href="/style.css">
</head>
<body>

    <!-- Navbar -->
    <nav class="account-nav">

        <h2>amz<span>.</span></h2>

        <a href="/profile" class="back-store">← Back to Profile</a>

        <div class="account-nav-links">
            <!--a href="/profile">♙ Profile</a-->
            <a href="/logout">↪ Logout</a>
        </div>

    </nav>

    <main class="edit-profile-main">

        <!-- Banner -->
        <section class="edit-banner">

            <div>
                <span>YOUR AMZ ACCOUNT</span>
                <h1>Edit Profile</h1>
                <p>Update your personal information and keep your account up to date.</p>
            </div>

            <div class="edit-banner-icon">✎</div>

        </section>

        <!-- Form Card -->
        <section class="edit-form-card">

            <div class="edit-form-heading">

                <div class="edit-avatar">✎</div>

                <div>
                    <h2>Personal Information</h2>
                    <p>Make changes to your account details below.</p>
                </div>

            </div>

            <form action="/update-profile" method="post">

                <div class="edit-fields-grid">

                    <div class="edit-field">
                        <label>Full Name</label>
                        <input type="text" name="name"
                               value="${customer.name}"
                               placeholder="Enter your full name"
                               required>
                    </div>

                    <div class="edit-field">
                        <label>Email Address</label>
                        <input type="email" name="email"
                               value="${customer.email}"
                               placeholder="Enter your email"
                               required>
                    </div>

                    <div class="edit-field">
                        <label>Mobile Number</label>
                        <input type="tel" name="mobile"
                               value="${customer.mobile}"
                               placeholder="Enter mobile number"
                               pattern="[0-9]{10}"
                               maxlength="10"
                               required>
                    </div>

                    <div class="edit-field">
                        <label>Username</label>
                        <input type="text" name="username"
                               value="${customer.username}"
                               placeholder="Enter username"
                               readonly>
                    </div>

                    <div class="edit-field full-width">
                        <label>Delivery Address</label>
                        <textarea name="address"
                                  placeholder="Enter your complete delivery address"
                                  required>${customer.address}</textarea>
                    </div>

                </div>

                <div class="edit-form-buttons">

                    <a href="/profile" class="cancel-edit-btn">
                        Cancel
                    </a>

                    <button type="submit" class="save-edit-btn">
                        ✓ Save Changes
                    </button>

                </div>

            </form>

        </section>
		
		
		<!-- Change Password Section -->

		<section class="change-password-card">

		    <div class="password-heading">

		        <div class="password-avatar">🔒</div>

		        <div>
		            <h2>Change Password</h2>
		            <p>Keep your AMZ account secure with a strong password.</p>
		        </div>

		    </div>

		    <form action="/update-password" method="post">

		        <div class="password-fields">

		            <div class="password-field">
		                <label>Current Password</label>
		                <input type="password"
		                       name="currentPassword"
		                       placeholder="Enter current password"
		                       required>
		            </div>

		            <div class="password-field">
		                <label>New Password</label>
		                <input type="password"
		                       name="newPassword"
		                       placeholder="Enter new password"
		                       minlength="6"
		                       required>
		            </div>

		            <div class="password-field">
		                <label>Confirm New Password</label>
		                <input type="password"
		                       name="confirmPassword"
		                       placeholder="Confirm new password"
		                       minlength="6"
		                       required>
		            </div>

		        </div>

		        <div class="password-button">
		            <button type="submit">
		                🔒 Update Password
		            </button>
		        </div>

		    </form>

		</section>

		
		
		
		
		

        <p class="edit-note">Your personal information is kept up to date for a better shopping experience.</p>

    </main>

    <!-- Footer -->
    <footer class="account-footer">
        <p>© 2026 AMZ Shopping. All Rights Reserved.</p>
    </footer>

</body>
</html>
