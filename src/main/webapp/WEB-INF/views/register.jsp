<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ArthSetu | Register</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap"
        rel="stylesheet">
	<link rel="StyleSheet" href="resources/css/index.css">
    <link rel="StyleSheet" href="resources/css/register.css">
</head>

<body>
    <a href="mainPage" class="back-home">← Back to Home</a>

    <div class="blob blob-1"></div>
    <div class="blob blob-2"></div>

    <div class="auth-container">
        <div class="auth-header">
            <a href="index.html" class="logo">ArthSetu</a>
            <p>Create an account to unlock personalized recommendations</p>
        </div>

        <!-- Setting action to point to the correct endpoint -->
        <form action="register" method="post">
            <div class="input-group">
                <label for="name">Full Name</label>
                <input type="text" name="name" id="fullname" placeholder="abc" required>
            </div>

            <div class="input-group">
                <label for="email">Email</label>
                <input type="email" name="email" id="email" placeholder="you@example.com" required>
            </div>

            <div class="input-group">
                <label for="password">Password</label>
                <input type="password" name="password" id="password" placeholder="••••••••" required>
            </div>

            <div class="input-group">
                <label for="contact">Mobile</label>
                <input type="text" name="contact" id="contact" placeholder="0000000000" required>
            </div>

            <div class="input-group">
                <label for="address">Address</label>
                <input type="text" name="address" id="address" placeholder="Address" required>
            </div>

            <!-- FIX 3: Removed the <a> tag wrapped around the submit button. Form submission handles navigation. -->
            <button type="submit" class="btn-submit">Create Account</button>
        </form>

        <div class="auth-footer">
            Already have an account? <a href="login">Sign in</a>
        </div>
    </div>
</body>

</html>