<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ArthSetu | Delete Product</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800&display=swap"
        rel="stylesheet">
    <link rel="stylesheet" href="index.css">
    <style>
        .delete-section {
            max-width: 600px;
            margin: 10rem auto 4rem;
            padding: 0 2rem;
            position: relative;
            z-index: 10;
            min-height: 60vh;
        }

        .delete-card {
            background: rgba(255, 255, 255, 0.02);
            border-radius: 24px;
            padding: 3rem;
            border: 1px solid rgba(239, 68, 68, 0.3);
            box-shadow: 0 25px 50px -12px rgba(239, 68, 68, 0.15);
            text-align: center;
            position: relative;
            overflow: hidden;
            backdrop-filter: blur(10px);
        }

        .delete-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #ef4444, #b91c1c);
        }

        .warning-icon {
            width: 80px;
            height: 80px;
            background: rgba(239, 68, 68, 0.1);
            color: #ef4444;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            margin: 0 auto 1.5rem;
            border: 1px solid rgba(239, 68, 68, 0.2);
            box-shadow: 0 0 20px rgba(239, 68, 68, 0.2);
        }

        .delete-title {
            font-size: 2.2rem;
            font-weight: 800;
            margin-bottom: 1rem;
            color: var(--white);
        }

        .delete-message {
            color: var(--text-muted);
            font-size: 1.1rem;
            line-height: 1.6;
            margin-bottom: 2rem;
        }

        .product-preview {
            background: rgba(0, 0, 0, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.05);
            border-radius: 16px;
            padding: 1.5rem;
            display: flex;
            align-items: center;
            gap: 1.5rem;
            margin-bottom: 2.5rem;
            text-align: left;
            transition: border-color 0.3s ease;
        }

        .product-preview:hover {
            border-color: rgba(239, 68, 68, 0.3);
        }

        .product-preview img {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 12px;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .preview-info h4 {
            color: var(--white);
            font-size: 1.2rem;
            font-weight: 600;
            margin-bottom: 0.3rem;
        }

        .preview-info p {
            color: var(--text-muted);
            font-size: 0.9rem;
            margin: 0;
        }

        .action-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
        }

        .btn-cancel {
            flex: 1;
            padding: 1rem;
            background: rgba(255, 255, 255, 0.05);
            color: var(--white);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            font-size: 1.05rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-cancel:hover {
            background: rgba(255, 255, 255, 0.1);
            border-color: rgba(255, 255, 255, 0.2);
            transform: translateY(-2px);
        }

        .btn-delete {
            flex: 1;
            padding: 1rem;
            background: linear-gradient(135deg, #ef4444, #b91c1c);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1.05rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            box-shadow: 0 10px 20px rgba(239, 68, 68, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .btn-delete:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 25px rgba(239, 68, 68, 0.4);
        }

        /* BACKGROUND BLOBS Override */
        .blob-1 {
            top: 15%;
            right: 20%;
            left: auto;
            background: #ef4444;
            opacity: 0.15;
        }

        .blob-2 {
            bottom: 30%;
            left: 10%;
            background: var(--secondary);
            opacity: 0.15;
        }

        @media (max-width: 600px) {
            .action-buttons {
                flex-direction: column;
            }

            .delete-card {
                padding: 2rem;
            }
        }
    </style>
</head>

<body>

    <!-- NAVBAR -->
    <nav class="navbar">
        <div class="nav-container">
            <a href="index.html" class="logo">ArthSetu<span>.AI</span></a>
            <ul class="nav-links">
                <li><a href="index.html">Home</a></li>
                <li><a href="category.html">Categories</a></li>
                <li><a href="contact.html">Contact Us</a></li>
                <li><a href="cart.html">Cart</a></li>
                <li><a href="login.html" class="btn-login">Login</a></li>
            </ul>
        </div>
    </nav>

    <!-- BEAUTIFUL BACKGROUND BLOBS -->
    <div class="blob blob-1"></div>
    <div class="blob blob-2"></div>

    <!-- MAIN DELETE SECTION -->
    <div class="delete-section">
        <div class="delete-card">
            <div class="warning-icon">
                ⚠️
            </div>
            <h1 class="delete-title">Delete Product?</h1>
            <p class="delete-message">
                Are you sure you want to delete this product? This action cannot be undone and will permanently remove
                the product from the catalog and all active carts.
            </p>

            <div class="product-preview">
                <img src="img/fitness.jpg" alt="Pulse Pro Fitness Tracker"
                    onerror="this.src='https://images.unsplash.com/photo-1575311373937-040b8e1fd5b0?auto=format&fit=crop&w=200&q=80';">
                <div class="preview-info">
                    <h4>Pulse Pro Fitness Tracker</h4>
                    <p>SKU: ARTH-FIT-001</p>
                    <p
                        style="color: #ef4444; margin-top: 6px; font-weight: 600; font-size: 0.85rem; text-transform: uppercase;">
                        Irreversible Action</p>
                </div>
            </div>

            <div class="action-buttons">
                <button class="btn-cancel" onclick="window.history.back()">
                    Cancel
                </button>
                <button class="btn-delete"
                    onclick="alert('Product deleted successfully'); window.location.href='index.html';">
                    🗑️ Yes, Delete Product
                </button>
            </div>
        </div>
    </div>

    <!-- FOOTER -->
    <footer>
        <div class="footer-content" style="text-align: center; padding: 2rem 2rem 2rem;">
            <div class="brand" style="font-size: 2rem; font-weight: 800; margin-bottom: 1rem; color: #fff;">ArthSetu.AI
            </div>
            <p style="color: #94a3b8; max-width: 450px; margin: 0 auto 2rem;">Bringing you the future of online shopping
                with intelligent recommendations.</p>
            <p class="copyright"
                style="border-top: 1px solid rgba(255,255,255,0.05); padding-top: 2rem; font-size: 0.9rem; color: rgba(148, 163, 184, 0.6);">
                © 2026 ArthSetu | Powered by AI Recommendations</p>
        </div>
    </footer>

</body>

</html>