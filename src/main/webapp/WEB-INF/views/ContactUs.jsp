<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ArthSetu | Contact Us</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="StyleSheet" href="resources/css/index.css">
    <link rel="StyleSheet" href="resources/css/contactUs.css">
    
</head>
<body>

    <!-- NAVBAR -->
    <nav class="navbar">
        <div class="nav-container">
            <a href="mainPage" class="logo">ArthSetu</a>
            <ul class="nav-links">
                <li><a href="mainPage">Home</a></li>
                <li><a href="category">Categories</a></li>
                <li><a href="saveContact" class="active">Contact Us</a></li>
                <li><a href="cart">Cart</a></li>
                <li><a href="login">Login</a></li>
            </ul>
        </div>
    </nav>

    <!-- BEAUTIFUL BACKGROUND BLOBS -->
    <div class="blob blob-1"></div>
    <div class="blob blob-2"></div>

    <!-- MAIN CONTACT SECTION -->
    <div class="contact-section">
        
        <!-- TEXT INFO & CARDS -->
        <div class="contact-info">
            <h1>Let's Connect</h1>
            <p>Have questions about how our AI recommendations work? Need support with a recent order? Our team is always here to assist you.</p>

            <div class="info-cards">
                <div class="info-card">
                    <div class="icon-circle">📍</div>
                    <div class="info-content">
                        <h3>Our Headquarters</h3>
                        <p>123 Innovation Drive, Tech City, TC 90210</p>
                    </div>
                </div>

                <div class="info-card">
                    <div class="icon-circle">✉️</div>
                    <div class="info-content">
                        <h3>Email Us</h3>
                        <p>support@arthsetu.ai</p>
                    </div>
                </div>

                <div class="info-card">
                    <div class="icon-circle">📞</div>
                    <div class="info-content">
                        <h3>Call Support</h3>
                        <p>+1 (800) 555-0199</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- FORM WRAPPER -->
        <div class="contact-form-wrapper">
            <form action="saveContact" method="POST">
                <div class="form-group">
                    <label for="name">Your Name</label>
                    <input type="text" name="name" id="name" class="form-control" placeholder="ABC" required>
                </div>
                
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" name="email" id="email" class="form-control" placeholder="abc@example.com" required>
                </div>

                <div class="form-group">
                    <label for="message">Your Message</label>
                    <textarea id="message" name="description" class="form-control" placeholder="How can we help you today?" required></textarea>
                </div>

                <button type="submit" class="btn-send">Send Message</button>
            </form>
        </div>

    </div>

    <!-- FOOTER -->
    <footer>
        <div class="footer-content" style="text-align: center; padding: 4rem 2rem 2rem; border-top: 1px solid rgba(255,255,255,0.05); margin-top: 4rem;">
            <div class="brand" style="font-size: 2rem; font-weight: 800; margin-bottom: 1rem; color: #fff;">ArthSetu</div>
            <p style="color: #94a3b8; max-width: 450px; margin: 0 auto 2rem;">Bringing you the future of online shopping with intelligent recommendations.</p>
            <p class="copyright" style="border-top: 1px solid rgba(255,255,255,0.05); padding-top: 2rem; font-size: 0.9rem; color: rgba(148, 163, 184, 0.6);">© 2026 ArthSetu | Powered by ArthSetu Developers.</p>
        </div>
    </footer>

</body>
</html>
