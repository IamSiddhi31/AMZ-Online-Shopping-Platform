
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>AMZ | Online Shopping</title>
    <link rel="stylesheet" href="/style.css">
</head>
<body>

    <!-- Main Navbar -->
    <header class="amz-header">

        <div class="amz-logo">
            amz<span>.</span>
        </div>

        <form class="amz-search" action="/search" method="get">
            <input type="text" name="keyword"
                   placeholder="Search products, brands and more">
            <button type="submit">⌕</button>
        </form>

        <div class="amz-user-links">
            <a href="/profile">♟ Profile</a>
            <a href="/">↪ Logout</a>
        </div>

    </header>

    <!-- Category Navbar -->
    <div class="amz-category-nav">

        <a href="/all-products">☰ All products</a>
        <a href="/get-product-by-category/Electronics">Electronics</a>
        <a href="/get-product-by-category/Fashion">Fashion</a>
        <a href="/get-product-by-category/HomeKitchen">Home & Kitchen</a>
        <a href="/get-product-by-category/Books">Books</a>
        <a href="/get-product-by-category/Sports">Sports</a>

    </div>

    <!-- Hero Section -->
    <section class="amz-hero">

        <div class="amz-hero-content">

            <span class="amz-small-heading">
                A LITTLE SOMETHING FOR EVERY DAY
            </span>

            <h1>
                Good finds.<br>
                Great everyday<br>
                value<span>.</span>
            </h1>

            <p>
                Discover useful things for your home, work
                and everything in between.
            </p>

            <a href="/all-products" class="amz-shop-btn">
                Explore Products →
            </a>

        </div>

        <!-- Shopping Illustration -->
        <div class="amz-hero-art">

            <div class="amz-yellow-circle"></div>

            <div class="amz-pink-card">
                <span>✦</span>
            </div>

            <div class="amz-blue-card">
                <div class="amz-card-image">
                    <div></div>
                </div>
                <span class="amz-orange-dot"></span>
            </div>

            <div class="amz-star">✳</div>

            <div class="amz-art-caption">
                Find your next<br>
                favourite thing.
            </div>

        </div>

    </section>

    <!-- Categories -->
    <section class="categories">

        <h2>Shop by Category</h2>

		<div class="category-list">

		    <a href="/get-product-by-category/Electronics" class="category-link">
		        <div>Electronics</div>
		    </a>

		    <a href="/get-product-by-category/Fashion" class="category-link">
		        <div>Fashion</div>
		    </a>

		    <a href="/get-product-by-category/HomeKitchen" class="category-link">
		        <div>Home & Kitchen</div>
		    </a>

		    <a href="/get-product-by-category/Beauty" class="category-link">
		        <div>Beauty</div>
		    </a>

		    <a href="/get-product-by-category/Books" class="category-link">
		        <div>Books</div>
		    </a>

		    <a href="/get-product-by-category/Sports" class="category-link">
		        <div>Sports</div>
		    </a>

		</div>

    </section>

	
	<!-- Featured Products -->

	<section class="products" id="products">

	    <h2>Featured Products</h2>

	    <div class="product-list">

	        <div class="product-card">

	            <img src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400"
	                 alt="Headphones">

	            <h3>Wireless Headphones</h3>

	            <p>₹1,499</p>

	            <a href="/all-products" class="explore-btn">
	                Explore Products
	            </a>

	        </div>

	        <div class="product-card">

	            <img src="https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400"
	                 alt="Watch">

	            <h3>Smart Watch</h3>

	            <p>₹2,499</p>

	            <a href="/all-products" class="explore-btn">
	                Explore Products
	            </a>

	        </div>

	        <div class="product-card">

	            <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400"
	                 alt="Shoes">

	            <h3>Sports Shoes</h3>

	            <p>₹1,999</p>

	            <a href="/all-products" class="explore-btn">
	                Explore Products
	            </a>

	        </div>

	        <div class="product-card">

	            <img src="https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=400"
	                 alt="Camera">

	            <h3>Digital Camera</h3>

	            <p>₹5,999</p>

	            <a href="/all-products" class="explore-btn">
	                Explore Products
	            </a>

	        </div>

	    </div>

	</section>

    <!-- Footer -->
    <footer>
        <p>© 2026 AMZ Shopping. All Rights Reserved.</p>
    </footer>

</body>
</html>

