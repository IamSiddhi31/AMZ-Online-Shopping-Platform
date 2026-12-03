
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>

<html>

<head>

    <title>My Wishlist | AMZ</title>

    <link rel="stylesheet" href="/style.css">

</head>

<body>

<!-- Navbar -->

<nav class="wishlist-navbar">

    <h2 class="wishlist-logo">amz<span>.</span></h2>

    <a href="/profile" class="wishlist-back">← Back to Profile</a>

    <a href="/logout" class="wishlist-logout">↪ Logout</a>

</nav>

<main class="wishlist-main">

    <!-- Wishlist Header -->

    <div class="wishlist-banner">

        <div>

            <span>YOUR PERSONAL COLLECTION</span>

            <h1>My Wishlist <span>♡</span></h1>

            <p>All your favourite products, saved in one place.</p>

        </div>

        <div class="wishlist-banner-icon">♡</div>

    </div>

    <div class="wishlist-heading">

        <div>

            <h2>Saved Products</h2>

            <p>Products you love and want to buy later.</p>

        </div>

        <span class="wishlist-count">

            ${wishlistItems.size()} Items

        </span>

    </div>

    <c:choose>

        <c:when test="${empty wishlistItems}">

            <div class="wishlist-empty">

                <div class="wishlist-empty-icon">♡</div>

                <h2>Your Wishlist is Empty</h2>

                <p>

                    You haven't saved any products yet.

                    Explore our store and save your favourites!

                </p>

                <a href="/all-products" class="wishlist-shop-btn">

                    Explore Products →

                </a>

            </div>

        </c:when>

        <c:otherwise>

            <div class="wishlist-grid">

                <c:forEach var="item" items="${wishlistItems}">

                    <div class="wishlist-card">

                        <div class="wishlist-image">

                            <img src="${item.product.imagePath}"
                                 alt="${item.product.productName}">

                        </div>

                        <div class="wishlist-card-details">

                            <p class="wishlist-category">

                                ${item.product.category}

                            </p>

                            <h3>${item.product.productName}</h3>

                            <div class="wishlist-price">

                                ₹${item.product.price}

                            </div>

                            <div class="wishlist-actions">

                                <form action="/add-to-cart" method="post">

                                    <input type="hidden"
                                           name="productId"
                                           value="${item.productId}">

                                    <button type="submit" class="wishlist-add-btn">

                                        Add to Cart

                                    </button>

                                </form>

                                <form action="/remove-from-wishlist" method="post">

                                    <input type="hidden"
                                           name="wishlistId"
                                           value="${item.id}">

                                    <button type="submit" class="wishlist-remove-btn">

                                        Remove

                                    </button>

                                </form>

                            </div>

                        </div>

                    </div>

                </c:forEach>

            </div>

        </c:otherwise>

    </c:choose>

</main>

<footer class="wishlist-footer">

    <p>© 2026 AMZ Shopping. All Rights Reserved.</p>

</footer>

</body>

</html>
