<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Contact.aspx.cs" Inherits="Contact" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Contact Us | Sadguru Furniture</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600&family=Playfair+Display:wght@400;600;700&display=swap" rel="stylesheet" />
    
    <style type="text/css">
        /* Global Styles */
        :root {
            --primary-dark: #0f1115;
            --secondary-dark: #15171b;
            --accent-gold: #d4af37;
            --text-light: #f5f5f5;
            --text-muted: #a0a0a0;
            --card-bg: #1a1c20;
            --input-bg: #22252a;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Outfit', sans-serif;
            background-color: var(--primary-dark);
            color: var(--text-light);
            line-height: 1.6;
        }

        h1, h2, h3, h4 { font-family: 'Playfair Display', serif; }
        a { text-decoration: none; color: inherit; transition: 0.3s; }

        /* Navbar */
        .navbar {
            position: fixed; top: 0; width: 100%; padding: 20px 50px;
            display: flex; justify-content: space-between; align-items: center;
            background: rgba(15, 17, 21, 0.95); backdrop-filter: blur(10px);
            z-index: 1000; border-bottom: 1px solid rgba(255,255,255,0.05);
        }
        .logo { font-size: 24px; font-weight: 700; color: var(--text-light); letter-spacing: 1px; }
        .logo span { color: var(--accent-gold); }
        .nav-links { display: flex; gap: 40px; }
        .nav-links a { color: var(--text-muted); font-size: 14px; text-transform: uppercase; letter-spacing: 1px; position: relative; }
        .nav-links a:hover, .nav-links a.active { color: var(--accent-gold); }
        .nav-links a::after { content: ''; position: absolute; width: 0; height: 1px; bottom: -5px; left: 0; background-color: var(--accent-gold); transition: 0.3s; }
        .nav-links a:hover::after, .nav-links a.active::after { width: 100%; }

        /* Hero */
        .hero {
            height: 50vh;
            background-image: url('image/contact_hero.png');
            background-size: cover;
            background-position: center;
            display: flex; align-items: center; justify-content: center;
            text-align: center; position: relative;
        }
        .hero::before {
            content: ''; position: absolute; top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(15, 17, 21, 0.7);
        }
        .hero-content { position: relative; z-index: 1; animation: fadeIn 1s ease; }
        .hero h1 { font-size: 56px; margin-bottom: 15px; }
        .hero p { font-size: 18px; color: #d0d0d0; }

        /* Contact Section */
        .contact-container {
            max-width: 1200px; margin: 80px auto; padding: 0 50px;
            display: grid; grid-template-columns: 1fr 1fr; gap: 60px;
        }

        /* Form */
        .contact-form {
            background: var(--card-bg);
            padding: 40px; border-radius: 8px;
            border: 1px solid rgba(255,255,255,0.05);
        }
        .form-group { margin-bottom: 25px; }
        .form-label { display: block; margin-bottom: 10px; color: var(--text-muted); font-size: 14px; letter-spacing: 1px; text-transform: uppercase; }
        .form-control {
            width: 100%; padding: 15px;
            background: var(--input-bg); border: 1px solid rgba(255,255,255,0.1);
            color: var(--text-light); font-family: 'Outfit', sans-serif;
            font-size: 16px; border-radius: 4px; transition: 0.3s;
        }
        .form-control:focus { outline: none; border-color: var(--accent-gold); background: #2a2d33; }
        textarea.form-control { resize: vertical; min-height: 150px; }
        
        .btn-submit {
            padding: 15px 40px; background-color: var(--accent-gold); color: var(--primary-dark);
            border: none; font-weight: 600; text-transform: uppercase; letter-spacing: 1px;
            cursor: pointer; transition: 0.3s; width: 100%;
        }
        .btn-submit:hover { background-color: #fff; }

        /* Info & Map */
        .contact-info { display: flex; flex-direction: column; gap: 40px; }
        .info-card {
            background: var(--secondary-dark); padding: 30px;
            border-left: 3px solid var(--accent-gold);
        }
        .info-title { font-size: 20px; margin-bottom: 15px; color: var(--text-light); }
        .info-text { color: var(--text-muted); margin-bottom: 5px; display: flex; align-items: center; gap: 10px; }
        
        .map-container {
            width: 100%; height: 300px; background: #333; overflow: hidden; border-radius: 8px;
            filter: grayscale(100%) invert(92%) contrast(83%); /* Dark Map Effect */
        }
        .map-container iframe { width: 100%; height: 100%; border: 0; }

        /* Footer */
        footer {
            background-color: #000; padding: 60px 50px; margin-top: 50px;
            border-top: 1px solid rgba(255,255,255,0.05); text-align: center;
        }
        .footer-logo { font-size: 20px; margin-bottom: 20px; font-family: 'Playfair Display', serif; }
        .copyright { color: var(--text-muted); font-size: 14px; }

        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        
        @media (max-width: 900px) {
            .contact-container { grid-template-columns: 1fr; }
            .hero h1 { font-size: 40px; }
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
                <a href="About.aspx">About</a>
                <a href="Product.aspx">Product</a>
                <a href="Offer.aspx">Offer</a>
                <a href="Contact.aspx" class="active">Contact</a>
            </div>
        </nav>

        <!-- Hero -->
        <header class="hero">
            <div class="hero-content">
                <h1>Get in Touch</h1>
                <p>We'd love to hear from you. Visit our showroom or send us a message.</p>
            </div>
        </header>

        <!-- Contact Content -->
        <div class="contact-container">
            
            <!-- Contact Form -->
            <div class="contact-form">
                <h3 style="margin-bottom: 30px; font-size: 28px;">Send a Message</h3>
                
                <div class="form-group">
                    <label class="form-label">Full Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="John Doe"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label class="form-label">Title / Subject</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="Inquiry about..."></asp:TextBox>
                </div>

                <div class="form-group">
                    <label class="form-label">Message</label>
                    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" CssClass="form-control" placeholder="Write your message here..."></asp:TextBox>
                </div>

                <asp:Button ID="btnSubmit" runat="server" Text="Send Message" 
                    CssClass="btn-submit" onclick="btnSubmit_Click" />
            </div>

            <!-- Info & Map -->
            <div class="contact-info">
                <div class="info-card">
                    <h4 class="info-title">Showroom Location</h4>
                    <p class="info-text">123, Furniture Market Road, Near City Center,</p>
                    <p class="info-text">Mumbai, Maharashtra - 400001</p>
                </div>

                <div class="info-card">
                    <h4 class="info-title">Contact Details</h4>
                    <p class="info-text"><strong>Phone:</strong> +91 98765 43210</p>
                    <p class="info-text"><strong>Email:</strong> info@sadgurufurniture.com</p>
                    <p class="info-text"><strong>Hours:</strong> Mon - Sat: 10:00 AM - 8:00 PM</p>
                </div>

                <div class="map-container">
                    <!-- Embedded Google Map -->
                    <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3770.73239031172!2d72.85!3d19.07!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x0!2zMTnCsDA0JzEyLjAiTiA3MsKwNTEnMDAuMCJF!5e0!3m2!1sen!2sin!4v1620000000000!5m2!1sen!2sin" allowfullscreen="" loading="lazy"></iframe>
                </div>
            </div>

        </div>

        <!-- Footer -->
        <footer>
            <div class="footer-logo">SADGURU<span>FURNITURE</span></div>
            <p class="copyright">&copy; 2026 Sadguru Furniture. All rights reserved.</p>
        </footer>

    </form>
</body>
</html>
