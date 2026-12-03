
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>

<html>

<head>

    <title>Category Products | AMZ</title>

    <link rel="stylesheet" href="/style.css">

</head>

<body>

    <section class="products-section">

        <!-- Category Header -->

        <div class="category-navbar">

            <h2>${category}</h2>

            <a href="/home">← Back to Home</a>

        </div>

        <!-- Search Results Heading -->

		<c:if test="${not empty keyword}">

		    <div class="search-result-heading">
		        <h2>Search Results for <span>"${keyword}"</span></h2>
		    </div>

		</c:if>

        <!-- Products -->

        <div class="product-container">

            <c:choose>

                <c:when test="${empty products}">

                    <div class="no-products">

                        <h2>No Products Found!</h2>

                        <p>
                            No products found for "${keyword}".
                            Try searching with another product name.
                        </p>

                        <a href="/all-products">Explore All Products</a>

                    </div>

                </c:when>

                <c:otherwise>

                    <c:forEach var="p" items="${products}">

                        <div class="product-card">

                            <img src="${p.imagePath}" alt="${p.productName}">

                            <h3>${p.productName}</h3>

                            <p class="product-price">₹${p.price}</p>

                            <div class="product-actions">

                                <!-- Add to Cart -->

                                <form action="/add-to-cart" method="post">

                                    <input type="hidden" name="productId" value="${p.id}">

                                    <button type="submit" class="add-cart-btn">

                                        <span>🛍️</span> Add to Cart

                                    </button>

                                </form>

                                <!-- Wishlist -->

                                <form action="/add-to-wishlist" method="post">

                                    <input type="hidden" name="productId" value="${p.id}">

                                    <button type="submit" class="add-wishlist-btn">

                                        <span>♡</span> Wishlist

                                    </button>

                                </form>

                            </div>

                        </div>

                    </c:forEach>

                </c:otherwise>

            </c:choose>

        </div>

    </section>

</body>

</html>
