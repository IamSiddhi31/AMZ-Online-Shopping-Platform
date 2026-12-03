
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>

<html>

<head>

    <title>Buy Now | AMZ</title>

    <link rel="stylesheet" href="/style.css">

</head>

<body>

    <!-- Navbar -->

    <nav class="buy-navbar">

        <h2 class="buy-logo">amz<span>.</span></h2>

        <a href="/my-cart" class="buy-back">← Back to Cart</a>

        <a href="/logout" class="buy-logout">↪ Logout</a>

    </nav>

    <main class="buy-main">

        <!-- Page Header -->

        <div class="buy-header">

            <span>COMPLETE YOUR PURCHASE</span>

            <h1>Checkout</h1>

            <p>Review your order and confirm your delivery details.</p>

        </div>

        <div class="buy-container">

            <!-- Left Section -->

            <div class="buy-left">

                <!-- Product Details -->

                <section class="buy-card">

                    <h2>Order Details</h2>

                    <c:set var="orderTotal" value="0" />

                    <c:forEach var="item" items="${cartItems}">

                        <c:set var="orderTotal"
                               value="${orderTotal + (item.product.price * item.quantity)}" />

                        <div class="buy-product">

                            <div class="buy-product-image">

                                <img src="${item.product.imagePath}"
                                     alt="${item.product.productName}">

                            </div>

                            <div class="buy-product-info">

                                <h3>${item.product.productName}</h3>

                                <p>${item.product.category}</p>

                                <span>Quantity: ${item.quantity}</span>

                                <h4>₹${item.product.price * item.quantity}</h4>

                            </div>

                        </div>

                    </c:forEach>

                </section>

                <!-- Customer Details -->

                <section class="buy-card">

                    <h2>Delivery Details</h2>

                    <form action="/place-order" method="post" id="orderForm">

                        <div class="buy-form-group">

                            <label>Full Name</label>

                            <input type="text"
                                   name="name"
                                   value="${customer.name}"
                                   required>

                        </div>

                        <div class="buy-form-group">

                            <label>Mobile Number</label>

                            <input type="tel"
                                   name="mobile"
                                   value="${customer.mobile}"
                                   pattern="[0-9]{10}"
                                   maxlength="10"
                                   required>

                        </div>

                        <div class="buy-form-group">

                            <label>Delivery Address</label>

                            <textarea name="address"
                                      rows="4"
                                      required>${customer.address}</textarea>

                        </div>

                        <!-- Payment Method -->

                        <div class="buy-payment">

                            <h2>Payment Method</h2>

                            <label class="cod-option">

                                <input type="radio"
                                       name="paymentMethod"
                                       value="Cash on Delivery"
                                       checked>

                                <span class="cod-icon">💵</span>

                                <span>

                                    <strong>Cash on Delivery</strong>

                                    <small>Pay when your order arrives.</small>

                                </span>

                            </label>

                        </div>

                        <!-- Order Summary -->

                        <div class="buy-total">

                            <div>

                                <span>Subtotal</span>

                                <strong>₹${orderTotal}</strong>

                            </div>

                            <div>

                                <span>Delivery Charges</span>

                                <strong class="buy-free">FREE</strong>

                            </div>

                            <div class="buy-grand-total">

                                <span>Total Amount</span>

                                <h2>₹${orderTotal}</h2>

                            </div>

                        </div>

                        <button type="submit" class="place-order-btn">

                            Place Order →

                        </button>

                    </form>

                </section>

            </div>

            <!-- Right Section -->

            <aside class="buy-right">

                <div class="buy-summary-card">

                    <h2>Order Summary</h2>

                    <p>${cartItems.size()} Products</p>

                    <div class="buy-summary-line">

                        <span>Subtotal</span>

                        <strong>₹${orderTotal}</strong>

                    </div>

                    <div class="buy-summary-line">

                        <span>Delivery</span>

                        <strong class="buy-free">FREE</strong>

                    </div>

                    <div class="buy-summary-divider"></div>

                    <div class="buy-summary-final">

                        <span>Total Payable</span>

                        <h2>₹${orderTotal}</h2>

                    </div>

                    <div class="buy-secure">

                        🔒 Safe and Secure Shopping

                    </div>

                </div>

            </aside>

        </div>

    </main>

    <footer class="buy-footer">

        <p>© 2026 AMZ Shopping. All Rights Reserved.</p>

    </footer>

</body>

</html>

