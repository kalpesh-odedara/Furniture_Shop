<%@ Page Language="C#" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="About" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>About Us | Sadguru Furniture</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600&family=Playfair+Display:wght@400;600;700&display=swap" rel="stylesheet" />
    
    <style type="text/css">
        /* Reuse Variables & Global Styles */
        :root {
            --primary-dark: #0f1115;
            --secondary-dark: #15171b;
            --accent-gold: #d4af37;
            --text-light: #f5f5f5;
            --text-muted: #a0a0a0;
            --card-bg: #1a1c20;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Outfit', sans-serif;
            background-color: var(--primary-dark);
            color: var(--text-light);
            line-height: 1.8; /* Increased line height for "long detail" readability */
            overflow-x: hidden;
        }

        h1, h2, h3, h4, h5 {
            font-family: 'Playfair Display', serif;
            font-weight: 600;
        }

        a { text-decoration: none; color: inherit; transition: 0.3s; }

        /* Navbar */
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

        .logo { font-size: 24px; font-weight: 700; color: var(--text-light); letter-spacing: 1px; }
        .logo span { color: var(--accent-gold); }

        .nav-links { display: flex; gap: 40px; }
        .nav-links a { color: var(--text-muted); font-size: 14px; text-transform: uppercase; letter-spacing: 1px; position: relative; }
        .nav-links a:hover, .nav-links a.active { color: var(--accent-gold); }
        .nav-links a::after { content: ''; position: absolute; width: 0; height: 1px; bottom: -5px; left: 0; background-color: var(--accent-gold); transition: 0.3s; }
        .nav-links a:hover::after, .nav-links a.active::after { width: 100%; }

        /* Hero Section - Large & Attractive */
        .hero {
            height: 80vh; /* Taller hero */
            background-image: url('image/about_hero.png');
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            position: relative;
        }
        .hero::before {
            content: ''; position: absolute; top: 0; left: 0; right: 0; bottom: 0;
            background: linear-gradient(180deg, rgba(15,17,21,0.3) 0%, rgba(15,17,21,0.95) 100%);
        }
        .hero-content { position: relative; z-index: 1; max-width: 900px; padding: 0 30px; animation: fadeIn 1.5s ease; }
        .hero h1 { font-size: 72px; margin-bottom: 25px; letter-spacing: -1px; }
        .hero p { font-size: 22px; color: #e0e0e0; font-weight: 300; max-width: 700px; margin: 0 auto; }

        /* General Section Styling */
        .section { padding: 120px 50px; position: relative; }
        .section-alt { background-color: var(--secondary-dark); }
        .container { max-width: 1400px; margin: 0 auto; }
        
        .section-header { margin-bottom: 70px; max-width: 800px; }
        .section-subtitle { color: var(--accent-gold); text-transform: uppercase; letter-spacing: 3px; font-size: 14px; display: block; margin-bottom: 15px; font-weight: 600; }
        .section-title { font-size: 48px; margin-bottom: 25px; line-height: 1.2; }
        .section-desc { font-size: 18px; color: var(--text-muted); max-width: 600px; }

        /* Split Layouts for "Long Detail" */
        .split-section {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 80px;
            align-items: center;
        }

        .split-content h3 { font-size: 36px; margin-bottom: 25px; color: var(--text-light); }
        .split-content p { margin-bottom: 25px; font-size: 17px; color: #b0b0b0; text-align: justify; }
        
        .image-wrapper { position: relative; overflow: hidden; border-radius: 4px; }
        .image-wrapper img { width: 100%; height: auto; display: block; transition: transform 0.7s ease; }
        .image-wrapper:hover img { transform: scale(1.03); }

        /* Featured Highlight (Template 1.jpg) */
        .featured-highlight {
            position: relative;
            margin: 100px 0;
            border-radius: 8px;
            overflow: hidden;
        }
        .featured-img { width: 100%; height: 600px; object-fit: cover; }
        .featured-overlay {
            position: absolute;
            bottom: 0; left: 0; width: 100%;
            padding: 60px;
            background: linear-gradient(to top, rgba(0,0,0,0.9), transparent);
        }
        .featured-text { max-width: 600px; }
        .featured-text h3 { font-size: 42px; color: var(--accent-gold); margin-bottom: 15px; }
        .featured-text p { font-size: 18px; color: #fff; }

        /* Grid Layouts */
        .grid-3 {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 40px;
        }
        
        .stat-card {
            background: rgba(255,255,255,0.03);
            padding: 40px;
            text-align: center;
            border: 1px solid rgba(255,255,255,0.05);
            transition: 0.3s;
        }
        .stat-card:hover { border-color: var(--accent-gold); transform: translateY(-5px); }
        .stat-number { font-size: 48px; color: var(--accent-gold); font-weight: 700; margin-bottom: 10px; font-family: 'Playfair Display', serif; }
        .stat-label { font-size: 16px; text-transform: uppercase; letter-spacing: 1px; color: var(--text-muted); }

        /* Footer */
        footer {
            background-color: #000;
            padding: 80px 50px;
            border-top: 1px solid rgba(255,255,255,0.05);
            text-align: center;
        }
        .footer-logo { font-size: 28px; margin-bottom: 30px; color: var(--text-light); font-family: 'Playfair Display', serif; }
        
        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }

        @media (max-width: 1024px) {
            .split-section { grid-template-columns: 1fr; gap: 50px; }
            .hero h1 { font-size: 56px; }
            .section { padding: 80px 30px; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <!-- Navigation -->
        <nav class="navbar">
            <div class="logo">SADGURU<span>FURNITURE</span></div>
            <div class="nav-links">
                <a href="Home.aspx">Home</a>
                <a href="About.aspx" class="active">About</a>
                <a href="Product.aspx">Product</a>
                <a href="Offer.aspx">Offer</a>
                <a href="Contact.aspx">Contact</a>
            </div>
        </nav>

        <!-- Hero -->
        <header class="hero">
            <div class="hero-content">
                <h1>Legacy of Craftsmanship</h1>
                <p>Since our inception, we have been dedicated to the art of fine furniture making, blending tradition with modern innovation to create spaces that inspire.</p>
            </div>
        </header>

        <!-- Our Story (Split Layout) -->
        <section class="section">
            <div class="container split-section">
                <div class="split-content">
                    <span class="section-subtitle">Our History</span>
                    <h3>A Journey of Excellence</h3>
                    <p>Sadguru Furniture began with a simple vision: to bring high-quality, handcrafted furniture into the homes of those who appreciate true artistry. Over the decades, we have evolved from a small local workshop into a premier destination for luxury furniture, yet our core values remain unchanged.</p>
                    <p>Every piece we create is a testament to our commitment to durability, aesthetics, and comfort. We believe that furniture is not just functional; it is the soul of a home. Our team of dedicated artisans works tirelessly to ensure that every curve, every joint, and every finish meets our rigorous standards of perfection.</p>
                </div>
                <div class="image-wrapper">
                    <img src="Image/about_showroom.png" alt="Our Modern Showroom" />
                </div>
            </div>
        </section>

        <!-- Craftsmanship (Split Layout Reversed) -->
        <section class="section section-alt">
            <div class="container split-section">
                <div class="image-wrapper">
                    <img src="Image/about_workshop.png" alt="Master Craftsman at Work" />
                </div>
                <div class="split-content">
                    <span class="section-subtitle">The Art of Marking</span>
                    <h3>Master Craftsmanship</h3>
                    <p>In an era of mass production, we take pride in the slow, deliberate process of hand-crafting furniture. Our workshop is a place where tradition meets technology. heavily relying on the skilled hands of master carpenters who have honed their craft over generations.</p>
                    <p>We source only the finest woods—Teak, Oak, Mahogany, and Walnut—ensuring that the foundation of your furniture is as strong as it is beautiful. From the initial selection of timber to the final polish, every step is executed with precision and passion. The result is furniture that doesn't just fill a space, but defines it.</p>
                </div>
            </div>
        </section>

         <!-- Featured Series (Template 1.jpg) -->
        <section class="section">
            <div class="container">
                <div class="section-header">
                    <span class="section-subtitle">Signature Collection</span>
                    <h2 class="section-title">The Royal Edit</h2>
                    <p class="section-desc">Our flagship collection that embodies the pinnacle of our design philosophy—bold, timeless, and exquisitely detailed.</p>
                </div>
                
                <div class="featured-highlight">
                    <img src="Image/Template 1.jpg" alt="Signature Furniture Piece" class="featured-img" />
                    <div class="featured-overlay">
                        <div class="featured-text">
                            <h3>Timeless Grandeur</h3>
                            <p>Experience the perfect harmony of classic design and modern comfort. Our signature pieces are designed to be the centerpiece of any room.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Design Process -->
        <section class="section section-alt">
            <div class="container split-section">
                <div class="split-content">
                    <span class="section-subtitle">Innovation</span>
                    <h3>Designed for Life</h3>
                    <p>Great design starts with a sketch and an idea. Our design team is constantly exploring new trends, materials, and ergonomics to create furniture that is not only visually stunning but also incredibly comfortable to use.</p>
                    <p>We work closely with interior designers and architects to understand the changing needs of modern living spaces. Whether it's a space-saving modular wardrobe or a statement dining table, our designs are conceptualized to enhance the way you live.</p>
                </div>
                <div class="image-wrapper">
                    <img src="Image/about_design.png" alt="Design Process Sketches" />
                </div>
            </div>
        </section>

        <!-- Stats / Details -->
        <section class="section">
            <div class="container grid-3">
                <div class="stat-card">
                    <div class="stat-number">25+</div>
                    <div class="stat-label">Years of Experience</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">5000+</div>
                    <div class="stat-label">Happy Customers</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">100%</div>
                    <div class="stat-label">Handcrafted Quality</div>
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
