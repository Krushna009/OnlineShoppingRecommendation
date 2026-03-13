<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	font-family: 'Segoe UI', sans-serif;
	background-color: #f4f6f9;
}

/* Navbar */
.navbar {
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

/* Sidebar */
.sidebar {
	height: 100vh;
	background: #343a40;
	padding-top: 20px;
}

.sidebar a {
	color: #ddd;
	display: block;
	padding: 12px 20px;
	text-decoration: none;
	transition: 0.3s;
}

.sidebar a:hover {
	background: #495057;
	color: #fff;
}

/* Dashboard Cards */
.card {
	border: none;
	border-radius: 12px;
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
}

/* Footer */
footer {
	background: #212529;
	color: white;
}
</style>

</head>
<body>

	<!-- HEADER / NAVBAR -->

	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
		<div class="container-fluid">

			<a class="navbar-brand fw-bold" href="#">SmartShop Admin</a>

			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarNav">
				<span class="navbar-toggler-icon"></span>
			</button>

			<div class="collapse navbar-collapse justify-content-end"
				id="navbarNav">

				<ul class="navbar-nav">

					<li class="nav-item"><a class="nav-link" href="#">Dashboard</a>
					</li>

					<li class="nav-item"><a class="nav-link" href="#">Products</a>
					</li>

					<li class="nav-item"><a class="nav-link" href="#">Orders</a></li>

					<li class="nav-item"><a class="nav-link" href="#">Users</a></li>

					<li class="nav-item"><a class="btn btn-danger btn-sm ms-3"
						href="logout">Logout</a></li>

				</ul>

			</div>

		</div>
	</nav>

	<!-- MAIN CONTENT -->

	<div class="container-fluid">

		<div class="row">

			<!-- SIDEBAR -->

			<div class="col-md-2 sidebar">

				<h5 class="text-white text-center mb-4">Admin Panel</h5>

				<a href="#">Dashboard</a> <a href="<c:url value='AddProduct'/>">Add
					Product</a> <a data-bs-toggle="collapse" href="#manageMenu"
					role="button"> Manage Products ▼ </a>

				<div class="collapse" id="manageMenu">

					<a href="<c:url value='viewProduct'/>" style="padding-left: 40px;">View Products </a> 
					<a href="<c:url value='updateProductPage'/>"style="padding-left: 40px;"> Update Product </a> 
					<a href="<c:url value='deleteProductPage'/>" style="padding-left: 40px;"> Delete Product </a>

				</div>
				<a href="#">Orders</a> <a href="#">Users</a> <a href="#">Reports</a>

			</div>

			<!-- DASHBOARD CONTENT -->

			<div class="col-md-10 p-4">

				<h3 class="mb-4">Admin Dashboard</h3>

				<div class="row g-4">

					<div class="col-md-3">

						<div class="card p-3 text-center">

							<h5>Total Products</h5>
							<h2 class="text-primary">00</h2>

						</div>

					</div>

					<div class="col-md-3">

						<div class="card p-3 text-center">

							<h5>Total Orders</h5>
							<h2 class="text-success">00</h2>

						</div>

					</div>

					<div class="col-md-3">

						<div class="card p-3 text-center">

							<h5>Total Users</h5>
							<h2 class="text-warning">000</h2>

						</div>

					</div>

					<div class="col-md-3">

						<div class="card p-3 text-center">

							<h5>Total Revenue</h5>
							<h2 class="text-danger">0000</h2>

						</div>

					</div>

				</div>

			</div>

		</div>

	</div>

	<!-- FOOTER -->

	<footer class="text-center py-3 mt-4">

		<div class="container">

			<p class="mb-0">© 2026 SmartShop Admin Panel | Built with Spring
				MVC</p>

		</div>

	</footer>

	<!-- Bootstrap JS -->

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>