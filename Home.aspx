<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sadguru Furniture | Premium Furniture</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600&family=Playfair+Display:wght@400;600&display=swap" rel="stylesheet" />
    
    <style type="text/css">
        /* Reset & Variables */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --primary-dark: #0f1115;
            --accent-gold: #d4af37;
            --text-light: #f5f5f5;
            --text-muted: #a0a0a0;
            --card-bg: #1a1c20;
        }

        body {
            font-family: 'Outfit', sans-serif;
            background-color: var(--primary-dark);
            color: var(--text-light);
            line-height: 1.6;
        }

        h1, h2, h3 {
            font-family: 'Playfair Display', serif;
            font-weight: 600;
        }

        a { text-decoration: none; color: inherit; transition: 0.3s; }

        /* Navigation */
        .navbar {
            position: fixed;
            top: 0;
            width: 100%;
            padding: 20px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: rgba(15, 17, 21, 0.95);
            backdrop-filter: blur(10px);
            z-index: 1000;
            border-bottom: 1px solid rgba(255,255,255,0.05);
        }

        .logo {
            font-size: 24px;
            font-weight: 700;
            color: var(--text-light);
            letter-spacing: 1px;
        }

        .logo span { color: var(--accent-gold); }

        .nav-links {
            display: flex;
            gap: 40px;
        }

        .nav-links a {
            color: var(--text-muted);
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
            position: relative;
        }

        .nav-links a:hover, .nav-links a.active {
            color: var(--accent-gold);
        }

        .nav-links a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 1px;
            bottom: -5px;
            left: 0;
            background-color: var(--accent-gold);
            transition: 0.3s;
        }

        .nav-links a:hover::after { width: 100%; }

        /* Hero Section */
        .hero {
            height: 100vh;
            background-image: url('image/hero.png'); /* Using new hero image */
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            position: relative;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: linear-gradient(180deg, rgba(15,17,21,0.4) 0%, rgba(15,17,21,0.8) 100%);
        }

        .hero-content {
            position: relative;
            z-index: 1;
            max-width: 800px;
            padding: 0 20px;
            animation: fadeInUp 1s ease-out;
        }

        .hero h1 {
            font-size: 64px;
            margin-bottom: 20px;
            line-height: 1.1;
        }

        .hero p {
            font-size: 18px;
            color: #d0d0d0;
            margin-bottom: 40px;
            font-weight: 300;
        }

        .btn-primary {
            display: inline-block;
            padding: 15px 40px;
            background-color: var(--accent-gold);
            color: var(--primary-dark);
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 1px;
            border: 1px solid var(--accent-gold);
        }

        .btn-primary:hover {
            background-color: transparent;
            color: var(--accent-gold);
        }

        /* Product Section */
        .section {
            padding: 100px 50px;
        }

        .section-header {
            text-align: center;
            margin-bottom: 60px;
        }

        .section-title {
            font-size: 36px;
            color: var(--text-light);
            margin-bottom: 10px;
        }

        .section-subtitle {
            color: var(--accent-gold);
            text-transform: uppercase;
            letter-spacing: 2px;
            font-size: 14px;
        }

        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            max-width: 1400px;
            margin: 0 auto;
        }

        .product-card {
            background: var(--card-bg);
            border-radius: 4px; /* Slight rounded corners */
            overflow: hidden;
            transition: transform 0.3s, box-shadow 0.3s;
            cursor: pointer;
            position: relative;
        }



        .product-image {
            width: 100%;
            height: 250px;
            object-fit: cover;
        }



        .product-info {
            padding: 25px;
        }

        .category-tag {
            font-size: 12px;
            color: var(--accent-gold);
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 8px;
            display: block;
        }

        .product-name {
            font-size: 20px;
            color: var(--text-light);
            margin-bottom: 15px;
            font-family: 'Playfair Display', serif;
        }

        .view-link {
            font-size: 13px;
            color: var(--text-muted);
            border-bottom: 1px solid transparent;
        }

        .product-card:hover .view-link {
            color: var(--text-light);
            border-color: var(--text-light);
        }

        /* Footer */
        footer {
            background-color: #000;
            padding: 60px 50px;
            margin-top: 50px;
            border-top: 1px solid rgba(255,255,255,0.05);
            text-align: center;
        }

        .footer-logo {
            font-size: 20px;
            margin-bottom: 20px;
            color: var(--text-light);
            font-family: 'Playfair Display', serif;
        }

        .copyright {
            color: var(--text-muted);
            font-size: 14px;
        }

        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Responsive */
        @media (max-width: 768px) {
            .navbar { padding: 20px; }
            .nav-links { display: none; } /* Simplified mobile view */
            .hero h1 { font-size: 42px; }
            .section { padding: 60px 20px; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <!-- Navigation -->
        <nav class="navbar">
            <div class="logo">SADGURU<span>FURNITURE</span></div>
            <div class="nav-links">
                <a href="Home.aspx" class="active">Home</a>
                <a href="About.aspx">About</a>
                <a href="Product.aspx">Product</a>
                <a href="Offer.aspx">Offer</a>
                <a href="Contact.aspx">Contact</a>
            </div>
        </nav>

        <!-- Hero Section -->
        <header class="hero">
            <div class="hero-content">
                <h1>Elevate Your Living Space</h1>
                <p>Discover our exclusive collection of premium handcrafted furniture designed for timeless elegance and comfort.</p>
                <a href="Product.aspx" class="btn-primary">View Collection</a>
            </div>
        </header>

        <!-- Product Section -->
        <section class="section">
            <div class="section-header">
                <span class="section-subtitle">Categories</span>
                <h2 class="section-title">Curated Collections</h2>
            </div>

            <div class="product-grid">
                <!-- Chairs -->
                <div class="product-card">
                    <img src="Image/Chair/1.jpg" alt="Luxury Chair" class="product-image" onerror="this.src='image/placeholder.jpg'" />
                    <div class="product-info">
                        <span class="category-tag">Seating</span>
                        <h3 class="product-name">Designer Chairs</h3>
                        <span class="view-link">Explore Collection &rarr;</span>
                    </div>
                </div>

                <!-- Sofas -->
                <div class="product-card">
                    <img src="Image/Sofa/4.jpg" alt="Premium Sofa" class="product-image" onerror="this.src='image/placeholder.jpg'" />
                    <div class="product-info">
                        <span class="category-tag">Living Room</span>
                        <h3 class="product-name">Modern Sofas</h3>
                        <span class="view-link">Explore Collection &rarr;</span>
                    </div>
                </div>

                <!-- Tea Tables / Tipai -->
                <div class="product-card">
                    <img src="Image/Tipai/7.jpg" alt="Coffee Table" class="product-image" onerror="this.src='image/placeholder.jpg'" />
                    <div class="product-info">
                        <span class="category-tag">Tables</span>
                        <h3 class="product-name">Coffee Tables</h3>
                        <span class="view-link">Explore Collection &rarr;</span>
                    </div>
                </div>

                <!-- Dining -->
                <div class="product-card">
                    <img src="Image/Dining/10.jpg" alt="Dining Set" class="product-image" onerror="this.src='image/placeholder.jpg'" />
                    <div class="product-info">
                        <span class="category-tag">Dining</span>
                        <h3 class="product-name">Dining Sets</h3>
                        <span class="view-link">Explore Collection &rarr;</span>
                    </div>
                </div>

                 <!-- Beds -->
                <div class="product-card">
                    <img src="Image/Bed/13.jpg" alt="Luxury Bed" class="product-image" onerror="this.src='image/placeholder.jpg'" />
                    <div class="product-info">
                        <span class="category-tag">Bedroom</span>
                        <h3 class="product-name">King Size Beds</h3>
                        <span class="view-link">Explore Collection &rarr;</span>
                    </div>
                </div>

                <!-- Dressing Tables -->
                <div class="product-card">
                    <img src="Image/Dressing/16.jpg" alt="Dressing Table" class="product-image" onerror="this.src='image/placeholder.jpg'" />
                    <div class="product-info">
                        <span class="category-tag">Bedroom</span>
                        <h3 class="product-name">Dressing Tables</h3>
                        <span class="view-link">Explore Collection &rarr;</span>
                    </div>
                </div>

                 <!-- Cupboards -->
                <div class="product-card">
                    <img src="Image/Tijori/19.jpg" alt="Cupboard" class="product-image" onerror="this.src='image/placeholder.jpg'" />
                    <div class="product-info">
                        <span class="category-tag">Storage</span>
                        <h3 class="product-name">Wardrobes</h3>
                        <span class="view-link">Explore Collection &rarr;</span>
                    </div>
                </div>

                <!-- New Modern Wardrobe -->
                <div class="product-card">
                    <img src="Image/Tijori/new_wardrobe.png" alt="Modern Specular Wardrobe" class="product-image" onerror="this.src='image/placeholder.jpg'" />
                    <div class="product-info">
                        <span class="category-tag">Storage</span>
                        <h3 class="product-name">Modern Wardrobes</h3>
                        <span class="view-link">Explore Collection &rarr;</span>
                    </div>
                </div>

                <!-- New Office Desk -->
                <div class="product-card">
                    <img src="Image/Office/study_table.png" alt="Office Desk" class="product-image" onerror="this.src='image/placeholder.jpg'" />
                    <div class="product-info">
                        <span class="category-tag">Office</span>
                        <h3 class="product-name">Study Tables</h3>
                        <span class="view-link">Explore Collection &rarr;</span>
                    </div>
                </div>

                <!-- New Luxury Sofa -->
                <div class="product-card">
                    <img src="Image/Sofa/new_sofa.png" alt="Luxury Sectional Sofa" class="product-image" onerror="this.src='image/placeholder.jpg'" />
                    <div class="product-info">
                        <span class="category-tag">Living Room</span>
                        <h3 class="product-name">Luxury Sectionals</h3>
                        <span class="view-link">Explore Collection &rarr;</span>
                    </div>
                </div>

                <!-- New TV Unit -->
                <div class="product-card">
                    <img src="Image/Living/tv_unit.png" alt="Modern TV Unit" class="product-image" onerror="this.src='image/placeholder.jpg'" />
                    <div class="product-info">
                        <span class="category-tag">Living Room</span>
                        <h3 class="product-name">TV Entertainment Unit</h3>
                        <span class="view-link">Explore Collection &rarr;</span>
                    </div>
                </div>

                <!-- New Bookshelf -->
                <div class="product-card">
                    <img src="Image/Office/bookshelf.png" alt="Modern Bookshelf" class="product-image" onerror="this.src='image/placeholder.jpg'" />
                    <div class="product-info">
                        <span class="category-tag">Office</span>
                        <h3 class="product-name">Modern Bookshelf</h3>
                        <span class="view-link">Explore Collection &rarr;</span>
                    </div>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer>
            <div class="footer-logo">SADGURU<span>FURNITURE</span></div>
            <p class="copyright">&copy; 2026 Sadguru Furniture. All rights reserved.</p>
        </footer>

    </form>
</body>
</html>
