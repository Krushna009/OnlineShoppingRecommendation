<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ArthSetu | Shop Categories</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap"
	rel="stylesheet">

<link rel="stylesheet" href="resources/css/index.css"><!-- Combine Css -->
<link rel="stylesheet" href="resources/css/category.css">

</head>
<body>

	<!-- NAVBAR -->
	<nav class="navbar">
		<div class="nav-container">
			<a href="mainPage" class="logo">ArthSetu</a>
			<ul class="nav-links">
				<li><a href="mainPage">Home</a></li>
				<li><a href="category" class="active">Categories</a></li>
				<li><a href="cart">Cart</a></li>
				<li><a href="saveContact">Contact Us</a></li>
				<li><a href="login">Login</a></li>
			</ul>
		</div>
	</nav>

	<!-- BACKGROUND BLOBS -->
	<div class="blob blob-1" style="top: -200px; left: -10%;"></div>
	<div class="blob blob-2" style="top: 40%; right: -10%;"></div>

	<!-- HEADER -->
	<div class="category-header">
		<h1>Curated Categories</h1>
		<p>Explore our wide selection of products. Our highlights items
			you are most likely to love based on current trends.</p>
	</div>



	<!-- FILTER TABS -->
	 <div class="filter-tabs">
        <button class="tab-btn active">All Items</button>
        <button class="tab-btn">Electronics</button>
        <button class="tab-btn">Fashion</button>
        <button class="tab-btn">Home Decor</button>
        <button class="tab-btn">Sports</button>
        <button class="tab-btn">Toys</button>
    </div>
	
	<!-- <div class="filter-tabs">

		<a href="category?category=All">
			<button class="tab-btn active">All Items</button>
		</a>
		<c:if test="${not empty catList}">
			<c:forEach var="cat" items="${catList}">
				<a href="category?category=${cat.name}">
					<button class="tab-btn">${cat.name}</button>
				</a>
			</c:forEach>
		</c:if>
	</div>  -->

	<!-- CATEGORY PRODUCT GRID -->
	<!-- PRODUCT GRID -->
	<div class="category-grid">
	
		<c:if test="${not empty productList}">
			<c:forEach var="product" items="${productList}">
				<div class="product-card">
					<div class="card-image">
						<img src="${product.image}" alt="${product.name}">
					</div>
					<div class="card-info">
						<span class="category">${product.category}</span>
						<h3>${product.name}</h3>
						<div class="price-row">
							<span class="price">₹ ${product.price}</span>
							<button class="add-cart">Add to Cart</button>
						</div>
					</div>
				</div>
			</c:forEach>
		</c:if>
	</div>

	<!-- FOOTER -->
	<footer>
		<div class="footer-content"
			style="text-align: center; padding: 4rem 2rem 2rem; border-top: 1px solid rgba(255, 255, 255, 0.05); margin-top: 4rem;">
			<div class="brand"
				style="font-size: 2rem; font-weight: 800; margin-bottom: 1rem; color: #fff;">ArthSetu.AI</div>
			<p style="color: #94a3b8; max-width: 450px; margin: 0 auto 2rem;">Bringing
				you the future of online shopping with intelligent recommendations.</p>
			<p class="copyright"
				style="border-top: 1px solid rgba(255, 255, 255, 0.05); padding-top: 2rem; font-size: 0.9rem; color: rgba(148, 163, 184, 0.6);">©
				2026 ArthSetu | Powered by ArthSetu Developers.</p>
		</div>
	</footer>

	<!-- Simple JS for tab interactivity -->
	<script>
        const tabs = document.querySelectorAll('.tab-btn');
        tabs.forEach(tab => {
            tab.addEventListener('click', () => {
                // Remove active class from all tabs
                tabs.forEach(t => t.classList.remove('active'));
                // Add active class to clicked tab
                tab.classList.add('active');
            });
        });
    </script>
</body>
</html>