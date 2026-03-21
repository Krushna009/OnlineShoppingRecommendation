<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f4f6f9;
}

.card-box {
    max-width: 500px;
    margin: 40px auto;
    padding: 25px;
    background: #fff;
    border-radius: 10px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

footer {
    background: #212529;
    color: white;
    margin-top: 40px;
}
</style>

</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="#">ArthSetu</a>

        <div class="collapse navbar-collapse justify-content-end">
            <ul class="navbar-nav">

                <li class="nav-item"><a class="nav-link" href="dashBoard">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="viewProduct">Products</a></li>
                <li class="nav-item"><a class="nav-link" href="UserPage">Category</a></li>
                <li class="nav-item"><a class="nav-link" href="viewUsers">Users</a></li>
                <li class="nav-item"><a class="nav-link" href="contacts">Contacts</a></li>

                <li class="nav-item">
                    <a class="btn btn-danger btn-sm ms-3" href="logout">Logout</a>
                </li>

            </ul>
        </div>
    </div>
</nav>

<!-- FORM -->
<div class="card-box">
    <h4 class="text-center mb-4">Add Product</h4>

    <form action="AddProduct" method="post" >

        <div class="mb-3">
            <label class="form-label">Name</label>
            <input type="text" name="name" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Category</label>
            <input type="text" name="category" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Price</label>
            <input type="number" name="price" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Description</label>
            <input type="text" name="description" class="form-control">
        </div>

        <div class="mb-3">
            <label class="form-label">Image</label>
            <input type="file" name="image" class="form-control">
        </div>

        <div class="mb-3">
            <label class="form-label">Stock</label>
            <input type="number" name="stock" class="form-control">
        </div>

        <div class="text-center">
           <button type="submit" class="btn btn-primary w-100">
    Add Product
</button> 
        </div>

    </form>

    <div class="text-center mt-3 text-success">
        <h5>${msg}</h5>
    </div>

</div>

<!-- FOOTER -->
<footer class="text-center py-3">
    <p class="mb-0">© 2026 ArthSetu | Powered by ArthSetu Developers.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
