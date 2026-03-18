<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Order.aspx.cs" Inherits="Order" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Complete Your Order | Sadguru Furniture</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600&family=Playfair+Display:wght@400;600;700&display=swap" rel="stylesheet" />
    
    <style type="text/css">
        /* Theme Config */
        :root {
            --primary-dark: #0f1115;
            --secondary-dark: #15171b;
            --accent-gold: #d4af37;
            --text-light: #f5f5f5;
            --text-muted: #a0a0a0;
            --card-bg: #1a1c20;
            --input-bg: #22252a;
            --border-color: rgba(255,255,255,0.05);
            --error-red: #ff4d4d;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Outfit', sans-serif;
            background-color: var(--primary-dark);
            color: var(--text-light);
            line-height: 1.6;
        }

        /* Navbar */
        .navbar {
            padding: 20px 50px;
            display: flex; justify-content: space-between; align-items: center;
            background: rgba(15, 17, 21, 0.95);
            border-bottom: 1px solid var(--border-color);
        }
        .logo { font-size: 24px; font-weight: 700; color: var(--text-light); }
        .logo span { color: var(--accent-gold); }
        .nav-links a { margin-left: 30px; color: var(--text-muted); text-decoration: none; text-transform: uppercase; font-size: 14px; }
        .nav-links a:hover { color: var(--accent-gold); }

        /* Order Container */
        .order-container {
            max-width: 1200px;
            margin: 50px auto;
            padding: 0 20px;
            display: grid;
            grid-template-columns: 1fr 1.5fr;
            gap: 50px;
        }

        /* Left Column: Product Summary */
        .product-summary {
            background: var(--card-bg);
            padding: 30px;
            border-radius: 8px;
            border: 1px solid var(--border-color);
            position: sticky;
            top: 20px;
            text-align: center;
        }
        .product-img { width: 100%; border-radius: 4px; margin-bottom: 20px; max-height: 300px; object-fit: cover; }
        .product-name { font-family: 'Playfair Display', serif; font-size: 24px; margin-bottom: 10px; color: var(--accent-gold); }
        .product-price { font-size: 22px; font-weight: 600; color: #fff; margin-bottom: 20px; }
        .product-details { text-align: left; padding-top: 20px; border-top: 1px dashed var(--border-color); }
        .detail-row { display: flex; justify-content: space-between; margin-bottom: 10px; color: var(--text-muted); }

        /* Right Column: Order Form */
        .order-form-container {
            background: var(--secondary-dark);
            padding: 40px;
            border-radius: 8px;
        }
        .form-title { font-family: 'Playfair Display', serif; font-size: 32px; margin-bottom: 30px; color: var(--text-light); }
        
        .form-group { margin-bottom: 20px; position: relative; }
        .form-label { display: block; margin-bottom: 8px; color: var(--text-muted); font-size: 14px; text-transform: uppercase; letter-spacing: 1px; }
        .form-control {
            width: 100%; padding: 12px;
            background: var(--input-bg);
            border: 1px solid var(--border-color);
            color: #fff; font-family: inherit; font-size: 16px;
            border-radius: 4px;
        }
        .form-control:focus { outline: none; border-color: var(--accent-gold); }

        /* Payment Specifics */
        .payment-options {
            background: var(--input-bg);
            padding: 20px;
            border-radius: 4px;
            margin-top: 10px;
        }
        .radio-list label { margin-left: 10px; color: var(--text-light); margin-right: 20px; cursor: pointer; }
        .radio-list input { cursor: pointer; }

        .payment-detail-field {
            display: none; /* Hidden by default */
            margin-top: 15px;
            padding: 15px;
            background: rgba(212, 175, 55, 0.05); /* Gold tint */
            border: 1px solid rgba(212, 175, 55, 0.2);
            border-radius: 4px;
        }

        .btn-confirm {
            width: 100%; padding: 15px;
            background: var(--accent-gold); color: var(--primary-dark);
            border: none; font-weight: 700; text-transform: uppercase; letter-spacing: 1px;
            cursor: pointer; margin-top: 30px; font-size: 16px; transition: 0.3s;
        }
        .btn-confirm:hover { background: #fff; }

        /* Validation Error Styles */
        .val-error { 
            color: var(--error-red); 
            font-size: 12px; 
            margin-top: 5px; 
            display: block; 
        }

        @media (max-width: 900px) {
            .order-container { grid-template-columns: 1fr; }
            .product-summary { position: static; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <!-- Navbar -->
        <nav class="navbar">
            <div class="logo">SADGURU<span>FURNITURE</span></div>
            <div class="nav-links">
                <a href="Product.aspx">Back to Shop</a>
                <a href="Offer.aspx">Offer</a>
            </div>
        </nav>

        <div class="order-container">
            
            <!-- Product Summary (Left) -->
            <div class="product-summary">
                <h3 style="margin-bottom: 20px; color: var(--text-muted); font-size: 14px; text-transform: uppercase;">You are ordering</h3>
                <asp:Image ID="imgProduct" runat="server" CssClass="product-img" />
                <h2 class="product-name" id="lblProductName" runat="server">Product Name</h2>
                <div class="product-price" id="lblPrice" runat="server">₹0</div>
                
                <div class="product-details">
                    <div class="detail-row">
                        <span>Quality Promise</span>
                        <span style="color: var(--accent-gold);">Premium Grade</span>
                    </div>
                    <div class="detail-row">
                        <span>Estimated Delivery</span>
                        <span>5-7 Days</span>
                    </div>
                </div>
            </div>

            <!-- Order Form (Right) -->
            <div class="order-form-container">
                <h1 class="form-title">Shipping & Payment</h1>

                <div class="form-group">
                    <label class="form-label">Full Name <span style="color:red">*</span></label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="John Doe"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="Full Name is required." CssClass="val-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <label class="form-label">Email Address <span style="color:red">*</span></label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="john@example.com"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="val-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Invalid Email format." ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" CssClass="val-error" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>

                <div class="form-group">
                    <label class="form-label">Shipping Address <span style="color:red">*</span></label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Full address with pincode"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" ErrorMessage="Shipping Address is required." CssClass="val-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <label class="form-label">Quantity <span style="color:red">*</span></label>
                    <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" Text="1" min="1"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvQuantity" runat="server" ControlToValidate="txtQuantity" ErrorMessage="Quantity is required." CssClass="val-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RangeValidator ID="rvQuantity" runat="server" ControlToValidate="txtQuantity" MinimumValue="1" MaximumValue="100" Type="Integer" ErrorMessage="Quantity must be at least 1." CssClass="val-error" Display="Dynamic"></asp:RangeValidator>
                </div>

                <div class="form-group">
                    <label class="form-label">Payment Method</label>
                    <div class="payment-options">
                        <!-- Use onClick logic to toggle fields -->
                        <asp:RadioButtonList ID="rblPayment" runat="server" CssClass="radio-list" RepeatDirection="Vertical" onclick="togglePaymentFields()">
                            <asp:ListItem Text="Cash on Delivery (COD)" Value="COD" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="UPI (GPay / PhonePe / Paytm)" Value="UPI"></asp:ListItem>
                            <asp:ListItem Text="Direct Bank Transfer" Value="Bank"></asp:ListItem>
                        </asp:RadioButtonList>
                        
                        <!-- Dynamic Fields -->
                        <div id="divUPI" class="payment-detail-field">
                            <label class="form-label" style="font-size: 12px;">Enter UPI ID <span style="color:red">*</span></label>
                            <asp:TextBox ID="txtUPI" runat="server" CssClass="form-control" placeholder="username@upi"></asp:TextBox>
                        </div>

                        <div id="divBank" class="payment-detail-field">
                            <label class="form-label" style="font-size: 12px;">Enter Account Number <span style="color:red">*</span></label>
                            <asp:TextBox ID="txtAccount" runat="server" CssClass="form-control" placeholder="Account Number"></asp:TextBox>
                        </div>
                    </div>
                </div>

                <asp:Button ID="btnConfirm" runat="server" Text="Confirm Order" CssClass="btn-confirm" OnClick="btnConfirm_Click" />
            </div>

        </div>

    </form>
    
    <script type="text/javascript">
        function togglePaymentFields() {
            var radios = document.getElementsByName("<%= rblPayment.UniqueID %>");
            var selectedValue = "COD"; // Default
            
            for (var i = 0; i < radios.length; i++) {
                if (radios[i].checked) {
                    selectedValue = radios[i].value;
                    break;
                }
            }

            var upiDiv = document.getElementById("divUPI");
            var bankDiv = document.getElementById("divBank");

            // Reset
            upiDiv.style.display = "none";
            bankDiv.style.display = "none";

            if (selectedValue === "UPI") {
                upiDiv.style.display = "block";
            }
            else if (selectedValue === "Bank") {
                bankDiv.style.display = "block";
            }
        }

        // Call once on load to handle back navigation or defaults
        window.onload = togglePaymentFields;
    </script>

     
</body>
</html>
