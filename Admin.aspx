<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Admin.aspx.cs" Inherits="Admin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Admin Dashboard | Sadguru Furniture</title>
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
            --sidebar-width: 250px;
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Outfit', sans-serif; background-color: var(--primary-dark); color: var(--text-light); display: flex; min-height: 100vh; }
        .admin-sidebar { width: var(--sidebar-width); background: var(--secondary-dark); border-right: 1px solid var(--border-color); position: fixed; height: 100%; padding: 30px 0; }
        .admin-logo { text-align: center; font-size: 20px; font-weight: 700; margin-bottom: 40px; color: var(--accent-gold); letter-spacing: 1px; }
        .menu-item { padding: 15px 30px; color: var(--text-muted); cursor: pointer; font-size: 14px; text-transform: uppercase; display: block; width: 100%; text-align: left; background: none; border: none; transition: 0.3s; }
        .menu-item:hover, .menu-item.active { color: var(--accent-gold); background: rgba(212, 175, 55, 0.05); border-left: 3px solid var(--accent-gold); }
        .admin-content { margin-left: var(--sidebar-width); padding: 40px; width: 100%; }
        .page-header { font-family: 'Playfair Display', serif; font-size: 32px; margin-bottom: 30px; border-bottom: 1px solid var(--border-color); padding-bottom: 20px; }
        .data-grid { width: 100%; border-collapse: collapse; background: var(--card-bg); border-radius: 8px; overflow: hidden; }
        .data-grid th { background: var(--accent-gold); color: var(--primary-dark); padding: 15px; text-align: left; }
        .data-grid td { padding: 15px; border-bottom: 1px solid var(--border-color); color: var(--text-muted); }
        .form-control { width: 100%; padding: 12px; background: var(--primary-dark); border: 1px solid var(--border-color); color: #fff; margin-bottom: 20px; }
        .btn-upload { padding: 12px 30px; background: var(--accent-gold); color: var(--primary-dark); border: none; font-weight: 700; cursor: pointer; }
        label { display: block; margin-bottom: 8px; color: var(--accent-gold); font-size: 14px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Login Panel -->
        <asp:Panel ID="pnlLogin" runat="server">
            <div style="display: flex; justify-content: center; align-items: center; height: 100vh;">
                <div style="background: var(--card-bg); padding: 40px; border-radius: 8px; width: 400px; text-align: center; border: 1px solid var(--border-color);">
                    <div class="admin-logo" style="margin-bottom: 20px;">ADMIN LOGIN</div>
                    <asp:TextBox ID="txtAdminId" runat="server" CssClass="form-control" placeholder="Admin ID"></asp:TextBox>
                    <asp:TextBox ID="txtAdminPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="Password"></asp:TextBox>
                    <asp:Button ID="btnLogin" runat="server" Text="LOGIN" CssClass="btn-upload" OnClick="btnLogin_Click" style="width: 100%;" />
                    <br /><br />
                    <asp:Label ID="lblLoginMsg" runat="server" ForeColor="#d4af37"></asp:Label>
                </div>
            </div>
        </asp:Panel>

        <!-- Dashboard Panel -->
        <asp:Panel ID="pnlDashboard" runat="server" Visible="false">
            <aside class="admin-sidebar">
                <div class="admin-logo">SADGURU ADMIN</div>
                <div class="sidebar-menu">
                    <asp:Button ID="btnOrder" runat="server" Text="Order Data" CssClass="menu-item active" OnClick="SwitchView" CommandArgument="0" />
                    <asp:Button ID="btnContact" runat="server" Text="Contact Data" CssClass="menu-item" OnClick="SwitchView" CommandArgument="1" />
                    <asp:Button ID="btnOffer" runat="server" Text="Upload Offer" CssClass="menu-item" OnClick="SwitchView" CommandArgument="2" />
                </div>
            </aside>

            <main class="admin-content">
                <asp:MultiView ID="mvAdmin" runat="server">
                    <asp:View ID="vOrder" runat="server">
                        <h2 class="page-header">Customer Orders</h2>
                        <asp:GridView ID="gvOrders" runat="server" CssClass="data-grid" AutoGenerateColumns="False" GridLines="None">
                            <Columns>
                                <asp:BoundField DataField="Name" HeaderText="Customer" />
                                <asp:BoundField DataField="Email" HeaderText="Email" />
                                <asp:BoundField DataField="Address" HeaderText="Address" />
                                <asp:BoundField DataField="Quantity" HeaderText="Qty" />
                                <asp:BoundField DataField="Payment" HeaderText="Payment" />
                            </Columns>
                        </asp:GridView>
                    </asp:View>

                    <asp:View ID="vContact" runat="server">
                        <h2 class="page-header">Contact Inquiries</h2>
                        <asp:GridView ID="gvContact" runat="server" CssClass="data-grid" AutoGenerateColumns="False" GridLines="None">
                            <Columns>
                                <asp:BoundField DataField="Name" HeaderText="Sender Name" />
                                <asp:BoundField DataField="title" HeaderText="Inquiry Title" />
                                <asp:BoundField DataField="message" HeaderText="Message Content" />
                            </Columns>
                        </asp:GridView>
                    </asp:View>

                    <asp:View ID="vOffer" runat="server">
                        <h2 class="page-header">Upload New Offer</h2>
                        <div style="background: var(--card-bg); padding: 30px; border-radius: 8px; max-width: 600px;">
                            <label>Product Name</label>
                            <asp:TextBox ID="txtOfferTitle" runat="server" CssClass="form-control" placeholder="Enter Product Name"></asp:TextBox>
                            
                            <label>Short Description</label>
                            <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Briefly describe the offer..."></asp:TextBox>

                            <div style="display: flex; gap: 20px;">
                                <div style="flex: 1;">
                                    <label>Original Price</label>
                                    <asp:TextBox ID="txtOldPrice" runat="server" CssClass="form-control" placeholder="1000"></asp:TextBox>
                                </div>
                                <div style="flex: 1;">
                                    <label>Offer Price</label>
                                    <asp:TextBox ID="txtNewPrice" runat="server" CssClass="form-control" placeholder="750"></asp:TextBox>
                                </div>
                            </div>

                            <label>Product Image</label>
                            <asp:FileUpload ID="fuOffer" runat="server" CssClass="form-control" />
                            
                            <asp:Button ID="btnUploadOffer" runat="server" Text="PUBLISH OFFER" CssClass="btn-upload" OnClick="btnUploadOffer_Click" />
                            <br /><br />
                            <asp:Label ID="lblMsg" runat="server" ForeColor="#d4af37"></asp:Label>
                        </div>
                    </asp:View>
                </asp:MultiView>
            </main>
        </asp:Panel>
    </form>
</body>
</html>