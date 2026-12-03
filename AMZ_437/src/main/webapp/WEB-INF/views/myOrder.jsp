
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>

<head>
    <title>My Orders | AMZ</title>
    <link rel="stylesheet" href="/style.css">
</head>

<body>

<nav class="order-navbar">

    <h2 class="order-logo">amz<span>.</span></h2>

    <a href="/profile" class="order-back">← Back to Profile</a>

    <a href="/logout" class="order-logout">↪ Logout</a>

</nav>

<main class="order-main">

    <div class="order-banner">

        <div>
            <span>YOUR SHOPPING JOURNEY</span>
            <h1>My Orders</h1>
            <p>Keep track of your purchases and deliveries.</p>
        </div>

        <div class="order-banner-icon">🛍️</div>

    </div>

    <div class="order-heading">

        <div>
            <h2>Order History</h2>
            <p>All your purchases in one place.</p>
        </div>

        <span class="order-count">
            ${orders.size()} Orders
        </span>

    </div>

    <c:choose>

        <c:when test="${empty orders}">

            <div class="order-empty">

                <div class="order-empty-icon">📦</div>

                <h2>No Orders Yet</h2>

                <p>
                    You haven't placed any orders yet.
                    Start shopping and your orders will appear here.
                </p>

                <a href="/" class="order-shop-btn">
                    Start Shopping →
                </a>

            </div>

        </c:when>

        <c:otherwise>

            <div class="order-list">

                <c:forEach var="order" items="${orders}">

                    <div class="order-card">

                        <div class="order-card-header">

                            <!--<div>
                                <span class="order-label">ORDER ID</span>
                                <h3>#${order.id}</h3>
                            </div>-->

                            <div>
                                <span class="order-label">ORDER DATE</span>
                                <p>${order.orderDate}</p>
                            </div>

                            <div class="order-status-box">

                                <span class="order-label">STATUS</span>

                                <c:choose>

                                    <c:when test="${order.status == 'Delivered'}">
                                        <span class="order-status delivered">
                                            Delivered
                                        </span>
                                    </c:when>

                                    <c:when test="${order.status == 'Cancelled'}">
                                        <span class="order-status cancelled">
                                            Cancelled
                                        </span>
                                    </c:when>

                                    <c:when test="${order.status == 'Shipped'}">
                                        <span class="order-status shipped">
                                            Shipped
                                        </span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="order-status pending">
                                            ${order.status}
                                        </span>
                                    </c:otherwise>

                                </c:choose>

                            </div>

                            <c:if test="${order.status == 'Placed'}">

                                <form action="/cancel-order" method="post">

                                    <input type="hidden" name="orderId"
                                           value="${order.id}">

                                    <button type="submit"
                                            class="cancel-order-btn"
                                            onclick="return confirm('Are you sure you want to cancel this order?')">

                                        Cancel Order

                                    </button>

                                </form>

                            </c:if>

                        </div>

                        <div class="order-card-products">

                            <c:forEach var="item" items="${order.orderItems}">

                                <div class="order-product">

                                    <div class="order-product-image">

                                        <img src="${item.imagePath}"
                                             alt="${item.productName}">

                                    </div>

                                    <div class="order-product-details">

                                        <h3>${item.productName}</h3>

                                        <p>${item.category}</p>

                                        <span>
                                            Quantity: ${item.quantity}
                                        </span>

                                    </div>

                                    <div class="order-product-price">
                                        ₹${item.subtotal}
                                    </div>

                                </div>

                            </c:forEach>

                        </div>

                        <div class="order-card-footer">

                            <div>
                                <span>Total Amount</span>
                                <h2>₹${order.totalAmount}</h2>
                            </div>

                            <div class="order-payment">
                                <span>Payment</span>
                                <p>${order.paymentMethod}</p>
                            </div>

                        </div>

                    </div>

                </c:forEach>

            </div>

        </c:otherwise>

    </c:choose>

</main>

<footer class="order-footer">

    <p>© 2026 AMZ Shopping. All Rights Reserved.</p>

</footer>

</body>
</html>
