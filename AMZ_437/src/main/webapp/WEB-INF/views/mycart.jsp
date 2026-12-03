<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="jakarta.tags.core" %>

		<!DOCTYPE html>
		<html>

		<head>
			<title>My Cart | AMZ</title>
			<link rel="stylesheet" href="/style.css">
		</head>

		<body>

			<nav class="cart-navbar">
				<h2 class="cart-logo">amz<span>.</span></h2>
				<a href="/profile" class="back-store">← Back to Profile</a>
				<a href="/logout" class="cart-logout">↪ Logout</a>
			</nav>

			<main class="cart-main">

				<div class="cart-banner">
					<div>
						<span>YOUR SHOPPING BAG</span>
						<h1>My Cart</h1>
						<p>Everything you love, all in one place.</p>
					</div>
					<div class="cart-banner-icon">🛍️</div>
				</div>

				<c:choose>

					<c:when test="${empty cartItems}">
						<div class="empty-cart">
							<div class="empty-cart-icon">🛍️</div>
							<h2>Your cart is looking empty!</h2>
							<p>
								Looks like you haven't added anything to your cart yet.
								Discover something you'll love.
							</p>
							<a href="/all-products" class="continue-btn">
								Continue Shopping
							</a>
						</div>
					</c:when>

					<c:otherwise>

						<c:set var="totalCartQuantity" value="0" />

						<c:forEach var="item" items="${cartItems}">
							<c:set var="totalCartQuantity" value="${totalCartQuantity + item.quantity}" />
						</c:forEach>

						<div class="cart-content">

							<section class="cart-products">

								<div class="cart-section-heading">
									<h2>Shopping Items</h2>
									<span>${totalCartQuantity} Items</span>
								</div>

								<c:forEach var="item" items="${cartItems}">

									<div class="cart-product-card" data-price="${item.product.price}"
										data-quantity="${item.quantity}">

										<div class="cart-select-product">
											<input type="checkbox" class="cart-select-checkbox" name="selectedCartIds"
												value="${item.id}" form="checkoutForm" checked>
										</div>

										<div class="cart-product-image">
											<img src="${item.product.imagePath}" alt="${item.product.productName}">
										</div>

										<div class="cart-product-details">

											<h3>${item.product.productName}</h3>

											<p class="cart-category">
												${item.product.category}
											</p>

											<p class="cart-price">
												<b>₹${item.product.price}</b>
											</p>

											<div class="cart-product-actions">

												<form action="/update-cart-quantity" method="post"
													class="quantity-form">

													<input type="hidden" name="cartId" value="${item.id}">

													<label for="quantity-${item.id}">
														Quantity:
													</label>

													<select name="quantity" id="quantity-${item.id}"
														onchange="this.form.submit()">

														<c:forEach var="q" begin="1" end="10">
															<option value="${q}" <c:if test="${q == item.quantity}">
																selected
																</c:if>>
																${q}
															</option>
														</c:forEach>

													</select>
												</form>

											</div>

											<div class="cart-subtotal">
												<span>Subtotal</span>
												<h3 class="product-subtotal">
													₹${item.product.price * item.quantity}
												</h3>
											</div>

										</div>

										<div class="cart-remove-section">

											<form action="/remove-from-cart" method="post">
												<input type="hidden" name="cartId" value="${item.id}">

												<button type="submit" class="remove-btn">
													Remove
												</button>
											</form>

										</div>

									</div>

								</c:forEach>

								<a href="/all-products" class="back-shopping">
									← Continue Shopping
								</a>

							</section>

							<aside class="order-summary">

								<h2>Order Summary</h2>

								<div class="summary-row">
									<span>Selected Products</span>
									<span id="selectedCount">
										${cartItems.size()}
									</span>
								</div>

								<div class="summary-row">
									<span>Delivery Charges</span>
									<span class="free-delivery">FREE</span>
								</div>

								<div class="summary-row">
									<span>Discount</span>
									<span>₹0</span>
								</div>

								<div class="summary-divider"></div>

								<div class="summary-total">
									<span>Total Amount</span>
									<h2 id="selectedTotal">₹0</h2>
								</div>

								<form action="/buy-now" method="post" id="checkoutForm">

									<button type="submit" class="checkout-btn" id="checkoutButton">
										Buy Now →
									</button>

								</form>

								<p class="secure-message">
									🔒 Safe and Secure Shopping
								</p>

							</aside>

						</div>

					</c:otherwise>

				</c:choose>

			</main>

			<footer class="cart-footer">
				<p>© 2026 AMZ Shopping. All Rights Reserved.</p>
			</footer>

			<script>

				function updateCartSummary() {

					let total = 0;
					let count = 0;

					let checkboxes = document.querySelectorAll(
						".cart-select-checkbox"
					);

					checkboxes.forEach(function (checkbox) {

						if (checkbox.checked) {

							let card = checkbox.closest(".cart-product-card");

							let price = parseFloat(card.dataset.price);
							let quantity = parseInt(card.dataset.quantity);

							total = total + (price * quantity);
							count = count + quantity;
						}
					});

					document.getElementById("selectedTotal").innerText =
						"₹" + total.toFixed(2);

					document.getElementById("selectedCount").innerText = count;

					document.getElementById("checkoutButton").disabled =
						count === 0;
				}

				document.querySelectorAll(".cart-select-checkbox")
					.forEach(function (checkbox) {
						checkbox.addEventListener("change", updateCartSummary);
					});

				updateCartSummary();

			</script>

		</body>

		</html>