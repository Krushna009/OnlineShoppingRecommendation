<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Main Page</title>
<link rel="stylesheet" href='<c:url value="/resources/CSS/style.css"/>' />
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
	crossorigin="anonymous"></script>
</head>
<body>
	<div class="container-fluid bg-dark">
		<!-- Container Div -->

		<div class="drawer">
			<button class="btn btn-primary" id="Admin-Head" type="button"
				data-bs-toggle="offcanvas" data-bs-target="#staticBackdrop"
				aria-controls="staticBackdrop">Admin Master</button>
			<!-- Sidebar Div -->

				<div class="offcanvas offcanvas-start" data-bs-backdrop="static"
					tabindex="-1" id="staticBackdrop"
					aria-labelledby="staticBackdropLabel">
					<div class="offcanvas-header">
						<h5 class="offcanvas-title" id="staticBackdropLabel">Admin</h5>
						<button type="button" class="btn-close " data-bs-dismiss="offcanvas"
						aria-label="Close"></button>
					</div>
					<div class="offcanvas-body">
						<div>
							<ul>
								<li> Course Master
									<ul>
										<li><a href="newRegister">Register</a></li>
										<li><a href="">Update Product</a></li>
									</ul>
								</li>
							</ul>
						</div>
					</div>
				</div>
			</div>
		</div>
</body>
</html>



