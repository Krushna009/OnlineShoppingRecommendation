<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ArthSetu | Shopping Cart</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
	<link rel="stylesheet" href="resources/css/index.css"><!-- Combine Css -->
	<link rel="stylesheet" href="resources/css/cart.css">
</head>
<body>

    <!-- Reusing the exact Navbar from the homepage -->
    <nav class="navbar">
        <div class="nav-container">
            <a href="index.html" class="logo">ArthSetu</a>
            <ul class="nav-links">
                <li><a href="index.html">Home</a></li>
                <li><a href="category.html">Categories</a></li>
                <li><a href="cart.html" class="active">Cart</a></li>
                <li><a href="login">Login</a></li>
            </ul>
        </div>
    </nav>

    <div class="page-header">
        <h1>Your Shopping Cart</h1>
    </div>

    <!-- Main Cart Layout -->
    <div class="cart-container">
        
        <!-- Cart Items List (Left) -->
        <div class="cart-items-wrapper">
            
            <div class="cart-list">
                
                <!-- Sample Cart Item 1 -->
                <div class="cart-item">
                    <img src="https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&q=80&w=400" alt="Product Image" class="item-img">
                    <div class="item-details">
                        <span class="item-category">Electronics</span>
                        <h3>Pro Smart Watch Series 5</h3>
                        <div class="item-price">$199.00</div>
                    </div>
                    <div class="item-actions">
                        <div class="qty-control">
                            <button class="qty-btn" onclick="decrease(this)">-</button>
                            <!-- NOTE: ID added for JS manipulation if needed -->
                            <input type="text" class="qty-input" value="1" readonly>
                            <button class="qty-btn" onclick="increase(this)">+</button>
                        </div>
                        <button class="remove-btn">Remove</button>
                    </div>
                </div>

                <!-- Sample Cart Item 2 -->
                <div class="cart-item">
                    <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&q=80&w=400" alt="Product Image" class="item-img">
                    <div class="item-details">
                        <span class="item-category">Fashion</span>
                        <h3>Urban Runner Sneakers</h3>
                        <div class="item-price">$145.00</div>
                    </div>
                    <div class="item-actions">
                        <div class="qty-control">
                            <button class="qty-btn" onclick="decrease(this)">-</button>
                            <input type="text" class="qty-input" value="2" readonly>
                            <button class="qty-btn" onclick="increase(this)">+</button>
                        </div>
                        <button class="remove-btn">Remove</button>
                    </div>
                </div>

                <!-- Sample Cart Item 3 -->
                <div class="cart-item">
                    <img src="https://images.unsplash.com/photo-1618220179428-22790b46a013?auto=format&fit=crop&q=80&w=400" alt="Product Image" class="item-img">
                    <div class="item-details">
                        <span class="item-category">Home Decor</span>
                        <h3>Modern Minimalist Lamp</h3>
                        <div class="item-price">$85.00</div>
                    </div>
                    <div class="item-actions">
                        <div class="qty-control">
                            <button class="qty-btn" onclick="decrease(this)">-</button>
                            <input type="text" class="qty-input" value="1" readonly>
                            <button class="qty-btn" onclick="increase(this)">+</button>
                        </div>
                        <button class="remove-btn">Remove</button>
                    </div>
                </div>

            </div>

            <!-- Shown when cart is empty -->
            <div class="empty-cart">
                <h3>Your Cart is currently empty</h3>
                <p style="color: var(--text-muted); margin-bottom: 1rem;">Looks like you haven't added anything to your cart yet.</p>
                <a href="index.html" class="btn-continue">Continue Shopping</a>
            </div>

        </div>

        <!-- Order Summary (Right) -->
        <div class="summary-wrapper">
            <h2>Order Summary</h2>
            
            <div class="summary-row">
                <span>Subtotal (4 items)</span>
                <span>$574.00</span>
            </div>
            <div class="summary-row">
                <span>Shipping</span>
                <span>Free</span>
            </div>
            <div class="summary-row">
                <span>Estimated Tax</span>
                <span>$40.18</span>
            </div>
            
            <div class="summary-row total">
                <span>Total</span>
                <span>$614.18</span>
            </div>

            <button class="btn-checkout">Proceed to Checkout</button>
        </div>

    </div>

    <!-- Small script to handle quantity UI toggles -->
    <script>
        function increase(btn) {
            let input = btn.previousElementSibling;
            input.value = parseInt(input.value) + 1;
        }

        function decrease(btn) {
            let input = btn.nextElementSibling;
            if (parseInt(input.value) > 1) {
                input.value = parseInt(input.value) - 1;
            }
        }
    </script>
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
</body>
</html>