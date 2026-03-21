<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ArthSetu | View Details</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
  	<link rel="stylesheet" href="resources/css/index.css">
  	<link rel="stylesheet" href="resources/css/viewProdDetails.css">
    
</head>
<body>

    <!-- NAVBAR -->
    <nav class="navbar">
        <div class="nav-container">
            <a href="mainPage" class="logo">ArthSetu<span>.AI</span></a>
            <ul class="nav-links">
                <li><a href="mainPage">Home</a></li>
                <li><a href="category">Categories</a></li>
                <li><a href="contact">Contact Us</a></li>
                <li><a href="cart">Cart</a></li>
                <li><a href="login" class="btn-login">Login</a></li>
            </ul>
        </div>
    </nav>

    <!-- BEAUTIFUL BACKGROUND BLOBS -->
    <div class="blob blob-1"></div>
    <div class="blob blob-2"></div>

    <!-- MAIN PRODUCT DETAILS SECTION -->
    <div class="details-section">
        
        <!-- PRODUCT GALLERY -->
        <div class="product-gallery">
            <div class="ai-match-badge">
                ✨ 98% Match for You
            </div>
            <img src="img/fitness.jpg" alt="Fitness Tracker" class="main-image">
        </div>

        <!-- PRODUCT INFO -->
        <div class="product-info">
            <div class="breadcrumb">
                <a href="mainPage">Home</a> &rsaquo; <a href="category">Electronics</a> &rsaquo; Wearables
            </div>
            
            <h1 class="product-title">Pulse Pro Fitness Tracker</h1>
            
            <div class="rating">
                ★ ★ ★ ★ ★ <span class="review-count">(1,284 Reviews)</span>
            </div>

            <div class="price-container">
                <span class="current-price">₹3,999</span>
                <span class="original-price">₹5,999</span>
                <span class="discount">Save 33%</span>
            </div>

            <p class="description">
                Stay on top of your fitness goals with our advanced fitness tracker. Powered by AI, it monitors your heart rate with medical-grade precision, tracks your steps, analyzes your sleep patterns, and provides actionable insights to achieve a healthier lifestyle.
            </p>

            <div class="action-buttons">
                <button class="btn-add-cart" onclick="window.location.href='cart'">
                    🛒 Add to Cart
                </button>
                <button class="btn-buy-now">
                    ⚡ Buy Now
                </button>
            </div>
        </div>

    </div>

    <!-- FOOTER -->
    <footer>
        <div class="footer-content" style="text-align: center; padding: 2rem 2rem 2rem;">
            <div class="brand" style="font-size: 2rem; font-weight: 800; margin-bottom: 1rem; color: #fff;">ArthSetu</div>
            <p style="color: #94a3b8; max-width: 450px; margin: 0 auto 2rem;">Bringing you the future of online shopping with intelligent recommendations.</p>
            <p class="copyright" style="border-top: 1px solid rgba(255,255,255,0.05); padding-top: 2rem; font-size: 0.9rem; color: rgba(148, 163, 184, 0.6);">© 2026 ArthSetu | Powered by ArthSetu Developers.</p>
        </div>
    </footer>

</body>
</html>
