<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Registration | Smart Shop</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Google Fonts -->
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap"
	rel="stylesheet">

<!-- Custom CSS -->
<style>
body {
	font-family: 'Inter', sans-serif;
	background-color: #f4f6f9;
	color: #333;
	min-height: 100vh;
	display: flex;
	flex-direction: column;
}

.card-custom {
	border: none;
	border-radius: 15px;
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.08);
	background: #fff;
	padding: 30px;
}

.form-control {
	border-radius: 8px;
	padding: 10px 12px;
	border: 1px solid #ced4da;
	margin-bottom: 15px;
}

.form-control:focus {
	border-color: #0d6efd;
	box-shadow: 0 0 0 0.2rem rgba(13, 110, 253, 0.25);
}

.btn-primary {
	background-color: #0d6efd;
	border-radius: 8px;
	padding: 12px;
	font-weight: 600;
	transition: all 0.3s ease;
}

.btn-primary:hover {
	transform: translateY(-2px);
	box-shadow: 0 5px 15px rgba(13, 110, 253, 0.3);
}

.alert {
	font-size: 0.9rem;
}

.login-link {
	text-align: center;
	margin-top: 15px;
}
</style>

</head>
<body>

	<div class="container">

		<div class="row justify-content-center align-items-center min-vh-100">

			<div class="col-12 col-sm-10 col-md-8 col-lg-6 col-xl-5">

				<div class="card card-custom">

					<h2 class="text-center mb-4">Create Account</h2>

					<!-- Success/Error Message -->
					<c:if test="${not empty msg}">
						<div class="alert alert-info text-center">${msg}</div>
					</c:if>

					<form action="register" method="post">
						<table>
							<tr>
								<td>Name :-</td>
								<td><input type="text" name="name" class="form-control"
									placeholder="Full Name" required></td>
							</tr>
							<tr>
								<td>Email :-</td>
								<td><input type="email" name="email" class="form-control"
									placeholder="Email Address" required></td>
							</tr>
							<tr>
								<td>Name :-</td>
								<td><input type="password" name="password"
									class="form-control" placeholder="Password" required></td>
							</tr>
							<tr>
								<td>Name :-</td>
								<td><input type="text" name="contact" class="form-control"
									placeholder="Contact Number" required></td>
							</tr>
							<tr>
								<td>Name :-</td>
								<td><textarea name="address" class="form-control" rows="3"
										placeholder="Address" required></textarea></td>
							</tr>
						</table>
						<div class="d-grid mt-3">
							<button type="submit" class="btn btn-primary btn-lg">Register</button>
						</div>
					</form>

					<div class="login-link">
						Already have an account? <a href="login"
							class="fw-bold text-decoration-none">Login here</a>
					</div>

				</div>

			</div>

		</div>

	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>