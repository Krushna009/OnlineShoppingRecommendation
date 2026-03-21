<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Data</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .container {
            margin-top: 50px;
        }
        .table-wrapper {
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .contain{
        	min-height: 400px;
        }
        .table th {
            background-color: #343a40;
            color: #fff;
        }
        .table tbody tr:hover {
            background-color: #f1f1f1;
        }
        .header {
            background-color: #343a40;
            color: #fff;
            padding: 15px;
            border-radius: 10px 10px 0 0;
            text-align: center;
        }
        .footer {
            background-color: #343a40;
            color: #fff;
            padding: 15px;
            text-align: center;
            margin-top: 50px;
            border-radius: 0 0 10px 10px;
        }
        .btn-back {
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
		<div class="container-fluid">
			<a class="navbar-brand fw-bold" href="#">ArthSetu</a>
			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarNav">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse justify-content-end"
				id="navbarNav">
				<ul class="navbar-nav">

					<li class="nav-item"><a class="nav-link" href="dashBoard">Dashboard</a>
					</li>

					<li class="nav-item"><a class="nav-link" href="viewProduct">Products</a>
					</li>

					<li class="nav-item"><a class="nav-link" href="UserPage">Category</a></li>

					<li class="nav-item"><a class="nav-link" href="viewUsers">Users</a></li>
					<li class="nav-item"><a class="nav-link" href="contacts">Contacts</a></li>

					<li class="nav-item"><a class="btn btn-danger btn-sm ms-3"
						href="logout">Logout</a></li>

				</ul>
			</div>
		</div>
	</nav>

<div class="contain">
        <table class="table ">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>password</th>
                    <th>address</th>
                    
                </tr>
            </thead>
            <tbody>
                <c:forEach var="user" items="${userList}">
                    <tr>
                        <td>${user.userid}</td>
                        <td>${user.name}</td>
                        <td>${user.email}</td>
                        <td>${user.contact}</td>
                        <td>${user.password}</td>
                        <td>${user.address}</td>
                        
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>


<div class="footer ">
    &copy; 2026 ArthSetu | Powered by ArthSetu Developers.
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>