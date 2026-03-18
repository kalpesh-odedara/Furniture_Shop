<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Offer.aspx.cs" Inherits="Offer" %>

<!DOCTYPE html>
<html>
<head id="Head1" runat="server">
    <title>Exclusive Offers | Sadguru Furniture</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600&family=Playfair+Display:wght@400;600&display=swap" rel="stylesheet" />
    <style>
        body { background-color: #0f1115; color: #fff; font-family: 'Outfit', sans-serif; padding-top: 80px; }
        
        :root {
            --primary-dark: #0f1115;
            --accent-gold: #d4af37;
            --text-light: #f5f5f5;
            --text-muted: #a0a0a0;
        }

        /* Navigation Bar */
        .navbar-custom {
            position: fixed; top: 0; width: 100%; padding: 20px 50px;
            display: flex; justify-content: space-between; align-items: center;
            background: rgba(15, 17, 21, 0.95); backdrop-filter: blur(10px);
            z-index: 1000; border-bottom: 1px solid rgba(255,255,255,0.05);
        }
        .logo { font-size: 24px; font-weight: 700; color: var(--text-light); text-decoration: none; }
        .logo span { color: var(--accent-gold); }
        .nav-links a { color: var(--text-muted); margin-left: 40px; text-transform: uppercase; text-decoration: none; font-size: 14px; }
        .nav-links a.active { color: var(--accent-gold); }

        /* Offer Cards */
        .offer-card {
            border: 2px solid #ffcc00;
            background-color: #111;
            transition: transform 0.3s ease;
            margin-bottom: 30px;
        }
        .offer-card:hover { transform: translateY(-5px); box-shadow: 0 0 15px rgba(255, 204, 0, 0.3); }
        
        .brand-yellow { color: #ffcc00; }
        .btn-claim { background-color: #ffcc00; color: #000; font-weight: bold; border-radius: 0; width: 100%; border: none; }
        .btn-claim:hover { background-color: #d4af37; }

        .discount-badge {
            position: absolute; top: 10px; right: 10px;
            background: #ffcc00; color: #000; padding: 5px 10px; font-weight: bold;
        }

        footer { background-color: #000; padding: 40px; text-align: center; border-top: 1px solid rgba(255,255,255,0.05); margin-top: 50px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar-custom">
            <a href="Home.aspx" class="logo">SADGURU<span>FURNITURE</span></a>
            <div class="nav-links">
                <a href="Home.aspx">Home</a>
                <a href="About.aspx">About</a>
                <a href="Product.aspx">Product</a>
                <a href="Offer.aspx" class="active">Offer</a>
                <a href="Contact.aspx">Contact</a>
            </div>
        </nav>

        <div class="container mt-5">
            <header class="text-center mb-5">
                <h1 class="display-4 fw-bold brand-yellow">SPECIAL <span class="text-white">OFFERS</span></h1>
                <p class="text-muted">Exclusive furniture deals curated for you.</p>
            </header>

            <div class="row">
                <asp:Repeater ID="rptOffers" runat="server">
                    <ItemTemplate>
                        <div class="col-md-4">
                            <div class="card offer-card h-100 position-relative">
                                <span class="discount-badge"><%# Eval("DiscountPercent") %>% OFF</span>
                                <img src='<%# Eval("ImagePath") %>' class="card-img-top" style="height: 220px; object-fit: cover;">
                                <div class="card-body d-flex flex-column">
                                    <h5 class="brand-yellow"><%# Eval("ProductName") %></h5>
                                    <p class="small text-muted"><%# Eval("Description") %></p>
                                    <div class="mt-auto">
                                        <div class="d-flex justify-content-between align-items-center mb-3">
                                            <span class="text-decoration-line-through text-muted small">$<%# Eval("OriginalPrice", "{0:N2}") %></span>
                                            <span class="fs-4 fw-bold text-white">$<%# Eval("OfferPrice", "{0:N2}") %></span>
                                        </div>
                                        <asp:Button ID="btnClaim" runat="server" Text="CLAIM NOW" CssClass="btn btn-claim" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <footer>
            <div class="brand-yellow mb-2">SADGURU FURNITURE</div>
            <p class="text-muted small">&copy; 2026 All Rights Reserved.</p>
        </footer>
    </form>
</body>
</html>