<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ArthSetu</title>
    <!-- Modern Font -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="resources/css/index.css">
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">
            <a href="mainPage" class="logo">ArthSetu</a>
            <ul class="nav-links">
                <li><a href="mainPage" class="active">Home</a></li>
                <li><a href="category">Categories</a></li>
                <li><a href="Cart">Cart</a></li>
                <li><a href="saveContact"> Contact Us</a></li>
                <li><a href="login" class="btn-login">Login</a></li>
            </ul>
        </div>
    </nav>

    <header class="hero">
        <div class="blob blob-1"></div>
        <div class="blob blob-2"></div>
        <div class="hero-content">
            <h1>Discover What You'll <span class="highlight">Love Next</span></h1>
            <p>Our intelligent recommendation engine learns your style and preferences to curate the perfect shopping experience, just for you.</p>
            <a href="#recommendations" class="cta-button">Explore Your Picks</a>
        </div>
        <div class="hero-image-wrapper">
            <img src="https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&q=80&w=800" alt="Shopping" class="hero-image">
            <div class="floating-badge badge-1">🌟 99% Match for You</div>
            <div class="floating-badge badge-2">🔥 Trending Now</div>
        </div>
    </header>

    <section id="recommendations" class="section rec-section">
        <div class="section-header">
            <h2>Recommended For You</h2>
            <p>Based on your recent browsing and global trends</p>
        </div>
        <div class="grid-container">
            <!-- Product Card 1 -->
            <div class="product-card">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&q=80&w=400" alt="Smart Watch">
                    <span class="match-score">98% Match</span>
                </div>
                <div class="card-info">
                    <span class="category">Electronics</span>
                    <h3>Pro Smart Watch Series 5</h3>
                    <div class="price-row">
                        <span class="price">$199.00</span>
                        <a href="view"><button class="add-cart">View</button></a>
                    </div>
                </div>
            </div>
            <!-- Product Card 2 -->
            <div class="product-card">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&q=80&w=400" alt="Sneakers">
                    <span class="match-score">95% Match</span>
                </div>
                <div class="card-info">
                    <span class="category">Fashion</span>
                    <h3>Urban Runner Sneakers</h3>
                    <div class="price-row">
                        <span class="price">$145.00</span>
                        <button class="add-cart">Add to Cart</button>
                    </div>
                </div>
            </div>
            <!-- Product Card 3 -->
            <div class="product-card">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&q=80&w=400" alt="Headphones">
                    <span class="match-score">92% Match</span>
                </div>
                <div class="card-info">
                    <span class="category">Audio</span>
                    <h3>Noise-Cancelling Headphones</h3>
                    <div class="price-row">
                        <span class="price">$299.00</span>
                        <button class="add-cart">Add to Cart</button>
                    </div>
                </div>
            </div>
            <!-- Product Card 4 -->
            <div class="product-card">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1618220179428-22790b46a013?auto=format&fit=crop&q=80&w=400" alt="Decor">
                    <span class="match-score">89% Match</span>
                </div>
                <div class="card-info">
                    <span class="category">Home Decor</span>
                    <h3>Modern Minimalist Lamp</h3>
                    <div class="price-row">
                        <span class="price">$85.00</span>
                        <button class="add-cart">Add to Cart</button>
                    </div>
                </div>
            </div>
            
            <!-- Product Card 5 -->
            <div class="product-card">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&q=80&w=400" alt="Camera">
                    <span class="match-score">87% Match</span>
                </div>
                <div class="card-info">
                    <span class="category">Photography</span>
                    <h3>Vintage Lens Camera</h3>
                    <div class="price-row">
                        <span class="price">$450.00</span>
                        <button class="add-cart">Add to Cart</button>
                    </div>
                </div>
            </div>

            <!-- Product Card 6 -->
            <div class="product-card">
                <div class="card-image">
                    <img src="https://images.unsplash.com/photo-1584916201218-f4242ceb4809?auto=format&fit=crop&q=80&w=400" alt="Backpack">
                    <span class="match-score">85% Match</span>
                </div>
                <div class="card-info">
                    <span class="category">Accessories</span>
                    <h3>All-Weather Trek Backpack</h3>
                    <div class="price-row">
                        <span class="price">$110.00</span>
                        <button class="add-cart">Add to Cart</button>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- AI Feature Highlight -->
    <section class="ai-feature">
        <div class="ai-content">
            <h2>Smarter Shopping Starts Here</h2>
            <p>Our recommendation engine analyzes millions of data points, purchase histories, and stylistic preferences to predict exactly what you need before you even search for it.</p>
            <ul class="ai-list">
                <li> Personalized feeds based on clicks</li>
                <li> Higher accuracy with every purchase</li>
                <li> Real-time trend integration</li>
            </ul>
        </div>
        <div class="ai-visual">
            <div class="data-ring"></div>
            <div class="data-ring ring-2"></div>
            <img src="https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&q=80&w=400" alt="Data Visualization AI">
        </div>
    </section>

    <section class="section categories-section">
        <div class="section-header">
            <h2>Explore Categories</h2>
            <p>Find more of what you love in our curated spaces</p>
        </div>
        <div class="cat-grid">
            <a href="category.html" class="cat-card">
                <img src="img/Electr.jpg" onerror="this.src='https://images.unsplash.com/photo-1498049794561-7780e7231661?w=400';">
                <div class="cat-overlay"><span>Electronics</span></div>
            </a>
            <a href="category.html" class="cat-card">
                <img src="img/fashon.jpg" onerror="this.src='https://images.unsplash.com/photo-1445205170230-053b83016050?w=400';">
                <div class="cat-overlay"><span>Fashion</span></div>
            </a>
            <a href="category.html" class="cat-card">
                <img src="img/sports.jpg" onerror="this.src='https://images.unsplash.com/photo-1461896836934-ffe607ba8211?w=400';">
                <div class="cat-overlay"><span>Sports</span></div>
            </a>
            <a href="category.html" class="cat-card">
                <img src="img/HomeDecor.jpg" onerror="this.src='https://images.unsplash.com/photo-1513694203232-719a280e022f?w=400';">
                <div class="cat-overlay"><span>Home Decor</span></div>
            </a>
        </div>
    </section>

    <footer>
        <div class="footer-content">
            <div class="brand">ArthSetu</div>
            <p>Bringing you the future of online shopping with intelligent recommendations.</p>
            <p class="copyright">© 2026 ArthSetu | Powered by ArthSetu Developers. </p>
        </div>
    </footer>
</body>
</html>