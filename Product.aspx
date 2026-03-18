<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Product.aspx.cs" Inherits="Product" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Our Collection | Sadguru Furniture</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600&family=Playfair+Display:wght@400;600;700&display=swap" rel="stylesheet" />
    
    <style type="text/css">
        :root {
            --primary-dark: #0f1115;
            --secondary-dark: #15171b;
            --accent-gold: #d4af37;
            --text-light: #f5f5f5;
            --text-muted: #a0a0a0;
            --card-bg: #1a1c20;
            --border-color: rgba(255,255,255,0.05);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Outfit', sans-serif;
            background-color: var(--primary-dark);
            color: var(--text-light);
            line-height: 1.6;
            overflow-x: hidden;
        }

        h1, h2, h3, h4 { font-family: 'Playfair Display', serif; font-weight: 600; }
        a { text-decoration: none; color: inherit; transition: 0.3s; }

        /* Navbar */
        .navbar {
            position: fixed; top: 0; width: 100%; padding: 20px 50px;
            display: flex; justify-content: space-between; align-items: center;
            background: rgba(15, 17, 21, 0.95); backdrop-filter: blur(10px);
            z-index: 1000; border-bottom: 1px solid var(--border-color);
        }
        .logo { font-size: 24px; font-weight: 700; color: var(--text-light); letter-spacing: 1px; }
        .logo span { color: var(--accent-gold); }
        .nav-links { display: flex; gap: 40px; }
        .nav-links a { color: var(--text-muted); font-size: 14px; text-transform: uppercase; letter-spacing: 1px; position: relative; }
        .nav-links a:hover, .nav-links a.active { color: var(--accent-gold); }
        .nav-links a::after { content: ''; position: absolute; width: 0; height: 1px; bottom: -5px; left: 0; background-color: var(--accent-gold); transition: 0.3s; }
        .nav-links a:hover::after, .nav-links a.active::after { width: 100%; }

        /* Page Layout */
        .page-container {
            display: flex;
            margin-top: 80px;
            min-height: 100vh;
        }

        /* Sidebar Filtering */
        .sidebar {
            width: 250px;
            background-color: var(--secondary-dark);
            border-right: 1px solid var(--border-color);
            padding: 40px 20px;
            position: fixed;
            height: 100%;
            overflow-y: auto;
        }

        .filter-header { font-size: 18px; color: var(--accent-gold); margin-bottom: 20px; text-transform: uppercase; letter-spacing: 1px; }
        
        .filter-list { list-style: none; }
        .filter-item {
            padding: 12px 15px;
            cursor: pointer;
            color: var(--text-muted);
            border-radius: 4px;
            transition: 0.2s;
            margin-bottom: 5px;
            font-size: 15px;
        }
        .filter-item:hover, .filter-item.active {
            background-color: rgba(212, 175, 55, 0.1);
            color: var(--accent-gold);
            padding-left: 20px; 
        }

        /* Main Content Grid */
        .main-content {
            margin-left: 250px;
            padding: 40px;
            width: 100%;
        }

        .category-title {
            font-size: 36px;
            margin-bottom: 30px;
            border-bottom: 1px solid var(--border-color);
            padding-bottom: 15px;
        }

        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 30px;
        }

        .product-card {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 6px;
            overflow: hidden;
            transition: 0.3s;
            position: relative;
            display: none; 
        }
        
        .product-card.show { display: block; animation: fadeInUp 0.5s ease; }

        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.3);
            border-color: var(--accent-gold);
        }

        .product-img-wrapper {
            position: relative;
            height: 250px;
            overflow: hidden;
        }
        .product-img {
            width: 100%; height: 100%; object-fit: cover;
            transition: transform 0.5s;
        }
        .product-card:hover .product-img { transform: scale(1.05); }

        .product-details { padding: 20px; }
        .product-cat { font-size: 12px; color: var(--accent-gold); text-transform: uppercase; margin-bottom: 5px; display: block; }
        .product-name { font-size: 18px; margin-bottom: 10px; color: var(--text-light); white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        .product-price { font-size: 16px; color: #fff; font-weight: 500; margin-bottom: 15px; }

        .btn-buy {
            display: block;
            width: 100%;
            padding: 10px;
            background-color: transparent;
            border: 1px solid var(--accent-gold);
            color: var(--accent-gold);
            text-align: center;
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 1px;
            transition: 0.3s;
            cursor: pointer;
        }
        .btn-buy:hover {
            background-color: var(--accent-gold);
            color: var(--primary-dark);
        }

        @keyframes fadeInUp { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }

        @media (max-width: 900px) {
            .sidebar { width: 100%; height: auto; position: relative; border-right: none; border-bottom: 1px solid var(--border-color); display: flex; overflow-x: auto; padding: 20px; white-space: nowrap; }
            .filter-item { display: inline-block; margin-right: 15px; }
            .main-content { margin-left: 0; padding: 20px; }
            .product-grid { grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <nav class="navbar">
            <div class="logo">SADGURU<span>FURNITURE</span></div>
            <div class="nav-links">
                <a href="Home.aspx">Home</a>
                <a href="About.aspx">About</a>
                <a href="Product.aspx" class="active">Product</a>
                <a href="Offer.aspx">Offer</a>
                <a href="Contact.aspx">Contact</a>
            </div>
        </nav>

        <div class="page-container">
            <aside class="sidebar">
                <div class="filter-header">Categories</div>
                <ul class="filter-list">
                    <li class="filter-item active" onclick="filterSelection('all')">All Products</li>
                    <li class="filter-item" onclick="filterSelection('chair')">Chairs</li>
                    <li class="filter-item" onclick="filterSelection('sofa')">Sofas</li>
                    <li class="filter-item" onclick="filterSelection('cupboard')">Cupboards</li>
                    <li class="filter-item" onclick="filterSelection('kitchen')">Kitchen Sets</li>
                    <li class="filter-item" onclick="filterSelection('dining')">Dining Tables</li>
                    <li class="filter-item" onclick="filterSelection('bookcase')">Bookcases</li>
                    <li class="filter-item" onclick="filterSelection('drawer')">Drawers</li>
                    <li class="filter-item" onclick="filterSelection('dressing')">Dressing Tables</li>
                    <li class="filter-item" onclick="filterSelection('reading')">Reading Tables</li>
                    <li class="filter-item" onclick="filterSelection('tv')">TV Drawers</li>
                </ul>
            </aside>

            <main class="main-content">
                <h2 class="category-title" id="catTitle">All Collection</h2>
                
                <div class="product-grid" id="productContainer">
                    
                    <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
                        <ItemTemplate>
                            <div class='product-card filter-div <%# Eval("Category") %>'>
                                <div class="product-img-wrapper">
                                    <img src='<%# Eval("Image") %>' class="product-img" alt='<%# Eval("Name") %>' />
                                </div>
                                <div class="product-details">
                                    <span class="product-cat"><%# Eval("Category") %></span>
                                    <h3 class="product-name"><%# Eval("Name") %></h3>
                                    <div class="product-price">₹<%# Eval("Price") %></div>
                                    <asp:Button ID="btnBuy" runat="server" Text="Buy Now" CssClass="btn-buy" 
                                        CommandName="Buy" 
                                        CommandArgument='<%# Eval("Name") + "|" + Eval("Price") + "|" + Eval("Image") %>' 
                                        UseSubmitBehavior="true" />
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                </div>
            </main>
        </div>

    </form>

    <script type="text/javascript">
        // Default show all
        filterSelection("all");

        function filterSelection(c) {
            var x, i;
            x = document.getElementsByClassName("product-card");
            var title = document.getElementById("catTitle");
            if (c == "all") title.innerText = "All Collection";
            else title.innerText = c.charAt(0).toUpperCase() + c.slice(1) + " Collection";
            if (c == "all") c = "";
            for (i = 0; i < x.length; i++) {
                removeClass(x[i], "show");
                if (x[i].className.indexOf(c) > -1) addClass(x[i], "show");
            }
            var btns = document.getElementsByClassName("filter-item");
            for (var j = 0; j < btns.length; j++) {
                btns[j].classList.remove("active");
                if (btns[j].getAttribute("onclick").indexOf(c || 'all') > -1) {
                    btns[j].classList.add("active");
                }
            }
        }
        function addClass(element, name) {
            var i, arr1, arr2;
            arr1 = element.className.split(" ");
            arr2 = name.split(" ");
            for (i = 0; i < arr2.length; i++) {
                if (arr1.indexOf(arr2[i]) == -1) { element.className += " " + arr2[i]; }
            }
        }
        function removeClass(element, name) {
            var i, arr1, arr2;
            arr1 = element.className.split(" ");
            arr2 = name.split(" ");
            for (i = 0; i < arr2.length; i++) {
                while (arr1.indexOf(arr2[i]) > -1) {
                    arr1.splice(arr1.indexOf(arr2[i]), 1);
                }
            }
            element.className = arr1.join(" ");
        }

        // Redirect to Order Page
        function buyNow(name, price, img) {
            var url = "Order.aspx?name=" + encodeURIComponent(name) + "&price=" + price + "&img=" + encodeURIComponent(img);
            window.location.href = url;
        }
    </script>
</body>
</html>
