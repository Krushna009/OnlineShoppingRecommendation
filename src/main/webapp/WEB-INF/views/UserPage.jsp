<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Shopping Recommendation System</title>

<style>
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: #f5f5f5; /* Light Grey */
}

/* Navbar */
.navbar {
	background: #0a2540; /* Royal Blue */
	padding: 15px;
	text-align: right;
}

.navbar a {
	color: white;
	text-decoration: none;
	margin: 0 15px;
	font-size: 18px;
}

.navbar a:hover {
	color: #333;
}

/* Banner */
.banner {
	height: 400px; /* Fix banner height */
	background-image: url("resources/images/2.jpg");
	background-size: cover; /* Image fits banner */
	background-position: center; /* Center the image */
	background-repeat: no-repeat;
	display: flex;
	flex-direction: column;
	justify-content: center;
	align-items: center;
}

.banner h1 {
	font-size: 40px;
	color: #0a2540; /* Royal Blue */
}

.banner p {
	font-size: 20px;
	color: #555;
}

.banner button {
	padding: 12px 25px;
	font-size: 16px;
	background: #0a2540; /* Royal Blue */
	color: white;
	border: none;
	border-radius: 6px;
	cursor: pointer;
}

.banner button:hover {
	background: #2f54c6;
}

/* Products */
.products {
	text-align: center;
	padding: 40px;
}

.products h2 {
	color: #333;
}

.product {
	display: inline-block;
	width: 300px;
	height: 200px;
	padding: 20px;
	margin: 20px;
	border: 1px solid #ddd; /* Light Grey */
	border-radius: 8px;
	background: white;
	box-shadow: 0px 3px 8px rgba(0, 0, 0, 0.1);
}

.product img {
	width: 120px;
}

.product h3 {
	color: #444;
}

/* View Button */
.view_btn {
	height: 40px;
	width: 90px;
	margin-top: 20px;
	background: #0a2540; /* Royal Blue */
	color: white;
	border: none;
	border-radius: 6px;
	cursor: pointer;
}

.view_btn:hover {
	background: #2f54c6;
}

/* About */
.about {
	background: #f5f5f5; /* Light Grey */
	text-align: center;
	padding: 40px;
}

.about h2 {
	color: #4169E1;
}

.about p {
	color: #444;
}

/* Footer */
.footer {
	background: #0a2540; /* Royal Blue */
	color: white;
	text-align: center;
	padding: 15px;
}

.footer p {
	color: white;
}
</style>
+
</head>

<body>

	<!-- Navigation Bar -->

	<div class="navbar">
		<a href="admin">Home</a>
		<a href="category.jsp">Category</a> 
		<a href="cart">Cart</a> 
		<a href="userLogin">Login</a> 
		<a href="#about">About</a>
		<a href="contactUs">Contact</a>
	</div>

	<!-- Banner -->

	<div class="banner"></div>

	<!-- Popular Products -->

	<div class="products">

		<h2>Popular Products</h2>

		<div class="product">
			<img src="resources/images/">
			<h3>Mobile</h3>
			<button class="view_btn">
				View
				<button>
		</div>

		<div class="product">
			<img src="resources/images/">
			<h3>Laptop</h3>
			<button class="view_btn">
				View
				<button>
		</div>

		<div class="product">
			<img src="resources/images/">
			<h3>Shoes</h3>
			<button class="view_btn">
				View
				<button>
		</div>

		<div class="product">
			<img src="images/">
			<h3>Clothes</h3>
			<button class="view_btn">
				View
				<button>
		</div>

		<div class="product">
			<img src="resources/images/">
			<h3>Toys</h3>
			<button class="view_btn">
				View
				<button>
		</div>

		<div class="product">

			<h3>Skincare</h3>
			<button class="view_btn">
				View
				<button>
		</div>

	</div>

	<!-- About Section -->

	<div class="about">

		<div class="about" id="about">

			<h2>About System</h2>

			<p>This Online Shopping Recommendation System helps users
				discover products easily. The system analyzes customer purchasing
				behavior and recommends products that are frequently bought together
				using the Apriori Algorithm.</p>

			<p>It improves the shopping experience by suggesting relevant
				products based on previous purchase patterns and transaction data.</p>

		</div>

		<!-- Footer -->

		<div class="footer">

			<p>© 2026 Online Shopping Recommendation System</p>

		</div>
</body>
</html>