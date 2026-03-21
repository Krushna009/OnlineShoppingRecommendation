<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ArthSetu | Login</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="StyleSheet" href="resources/css/login.css">
    <link rel="StyleSheet" href="resources/css/index.css">
</head>
<body>
    <a href="mainPage" class="back-home">← Back to Home</a>
    
    <div class="blob blob-1"></div>
    <div class="blob blob-2"></div>

    <div class="auth-container">
        <div class="auth-header">
            <a href="mainPage" class="logo">ArthSetu</a>
            <p>Welcome back! Let's find what you love.</p>
        </div>

        <form action="login1" method="POST">
            <div class="input-group">
                <label for="email">Email Address</label>
                <input type="email" name="email" id="email" placeholder="you@example.com" required>
            </div>

            <div class="input-group">
                <label for="password">
                    <span>Password</span>
                    <a href="#" class="forgot-password">Forgot?</a>
                </label>
                <input type="password" name="password" id="password" placeholder="••••••••" required>
            </div>

            <button type="submit" class="btn-submit">Sign In</button>
        </form>

        <div class="auth-footer">
            Don't have an account? <a href="register">Sign up</a>
        </div>
    </div>
    <!-- FOOTER -->
    
    
</body>
</html>