using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Product : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindProducts();
        }
    }

    private void BindProducts()
    {
        rptProducts.DataSource = GetProductList();
        rptProducts.DataBind();
    }

    protected void rptProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Buy")
        {
            // Format: "Name|Price|Image"
            string[] args = e.CommandArgument.ToString().Split('|');
            if (args.Length >= 3)
            {
                string name = args[0];
                string price = args[1];
                string img = args[2];

                // Redirect to Order Page
                string url = "Order.aspx?name=" + Server.UrlEncode(name) + "&price=" + price + "&img=" + Server.UrlEncode(img);
                Response.Redirect(url);
            }
        }
    }

    // Data Class
    public class ProductDetail
    {
        public string Name { get; set; }
        public string Image { get; set; }
        public int Price { get; set; }
        public string Category { get; set; } 
    }

    // Inventory
    private List<ProductDetail> GetProductList()
    {
        List<ProductDetail> list = new List<ProductDetail>();

        // CHAIRS
        string[] chairImgs = {"Image/Chair/1.jpg", "Image/Chair/2.jpg", "Image/Chair/3.jpg", "Image/Chair/n.jpg", "Image/Chair/chair_ergonomic.png", "Image/Tipai/7.jpg"};
        string[] chairNames = {"Royal Teak Chair", "Modern Lounge Chair", "Accent Velvet Chair", "Dining Chair", "Ergonomic Office Chair", "Ottoman Stool"};
        for(int i=0; i<chairImgs.Length; i++) 
            list.Add(new ProductDetail{ Name=chairNames[i], Image=chairImgs[i], Price=4500 + i*500, Category="chair" });

        // SOFAS
        string[] sofaImgs = {"Image/Sofa/new_sofa.png", "Image/Sofa/sofa_chesterfield.png", "Image/Sofa/sofa_green.png", "Image/Sofa/4.jpg", "Image/Sofa/5.jpg", "Image/Sofa/6.jpg"};
        string[] sofaNames = {"Cloud Sectional", "Classic Chesterfield", "Emerald Velvet", "Modern Fabric Sofa", "L-Shaped Grey Sofa", "Luxury Beige Suite"};
        for(int i=0; i<sofaImgs.Length; i++) 
            list.Add(new ProductDetail{ Name=sofaNames[i], Image=sofaImgs[i], Price=25000 + i*2000, Category="sofa" });

        // CUPBOARDS
        string[] cupboardImgs = {"Image/Tijori/new_wardrobe.png", "Image/Tijori/wardrobe_glass.png", "Image/Tijori/cupboard_antique.png", "Image/Tijori/19.jpg", "Image/Tijori/20.jpg", "Image/Tijori/21.jpg"};
        string[] cupboardNames = {"Modern Master Wardrobe", "Glass Walk-In Closet", "Antique Carved Wardrobe", "Classic Wooden Almirah", "Sliding Door Wardrobe", "Tall Storage Unit"};
        for(int i=0; i<cupboardImgs.Length; i++) 
            list.Add(new ProductDetail{ Name=cupboardNames[i], Image=cupboardImgs[i], Price=18000 + i*3000, Category="cupboard" });

        // KITCHEN
        string[] kitchenImgs = {"Image/Kitchen/kitchen_set.png", "Image/Kitchen/kitchen_rustic.png", "Image/Kitchen/kitchen_black.png", "Image/Kitchen/kitchen_island.png", "Image/Dining/11.jpg", "Image/Dining/12.jpg"};
        string[] kitchenNames = {"Modern Modular Kitchen", "Rustic Farmhouse Kitchen", "Midnight Matte Kitchen", "Marble Island Kitchen", "Breakfast Dining Set", "Family Kitchen Table"};
        for(int i=0; i<kitchenImgs.Length; i++) 
            list.Add(new ProductDetail{ Name=kitchenNames[i], Image=kitchenImgs[i], Price=45000 + i*5000, Category="kitchen" });

        // DINING
        string[] diningImgs = {"Image/Dining/10.jpg", "Image/Dining/11.jpg", "Image/Dining/12.jpg", "Image/Dining/n.jpg", "Image/Tipai/8.jpg", "Image/Tipai/9.jpg"};
        string[] diningNames = {"6 Seater Dining", "Glass Top Dining", "Round Family Table", "Compact 4 Seater", "Coffee Dining", "Side Dining Table"};
        for(int i=0; i<diningImgs.Length; i++) 
            list.Add(new ProductDetail{ Name=diningNames[i], Image=diningImgs[i], Price=12000 + i*3000, Category="dining" });

        // BOOKCASE
        string[] bookImgs = {"Image/Office/bookshelf.png", "Image/Office/bookcase_geo.png", "Image/Tijori/19.jpg", "Image/Drawer/drawer_tall.png", "Image/Office/study_table.png", "Image/Tijori/21.jpg"};
        string[] bookNames = {"Standard Bookshelf", "Geometric Art Shelf", "Closed Book Cabinet", "Tall Storage Shelf", "Study Desk with Shelf", "Library Unit"};
        for(int i=0; i<bookImgs.Length; i++) 
            list.Add(new ProductDetail{ Name=bookNames[i], Image=bookImgs[i], Price=6500 + i*500, Category="bookcase" });

        // DRAWERS
        string[] drawerImgs = {"Image/Drawer/drawer.png", "Image/Drawer/drawer_tall.png", "Image/Tijori/20.jpg", "Image/Dressing/17.jpg", "Image/Tipai/n.jpg", "Image/Template 1.jpg"};
        string[] drawerNames = {"Wide Console Chest", "Tall Vertical Drawer", "Wardrobe Drawer Unit", "Vanity Drawer", "Bedside Drawer", "Premium Chest"};
        for(int i=0; i<drawerImgs.Length; i++) 
            list.Add(new ProductDetail{ Name=drawerNames[i], Image=drawerImgs[i], Price=8500 + i*1500, Category="drawer" });

        // DRESSING
        string[] dressImgs = {"Image/Dressing/16.jpg", "Image/Dressing/dressing_hollywood.png", "Image/Dressing/17.jpg", "Image/Dressing/18.jpg", "Image/Dressing/n.jpg", "Image/Tijori/wardrobe_glass.png"};
        string[] dressNames = {"Classic Vanity", "Hollywood Glam", "Modern Dresser", "Minimalist Mirror", "Compact Vanity", "Walk-In Dressing"};
        for(int i=0; i<dressImgs.Length; i++) 
            list.Add(new ProductDetail{ Name=dressNames[i], Image=dressImgs[i], Price=9500 + i*2000, Category="dressing" });

        // READING
        string[] readImgs = {"Image/Reading/reading_table.png", "Image/Reading/reading_industrial.png", "Image/Office/study_table.png", "Image/Tipai/7.jpg", "Image/Tipai/8.jpg", "Image/Dining/10.jpg"};
        string[] readNames = {"Minimalist Study", "Industrial Desk", "Executive Office Desk", "Laptop Easy Table", "Coffee Study Table", "Large Work Desk"};
        for(int i=0; i<readImgs.Length; i++) 
            list.Add(new ProductDetail{ Name=readNames[i], Image=readImgs[i], Price=3500 + i*1000, Category="reading" });

        // TV
        string[] tvImgs = {"Image/Living/tv_unit.png", "Image/Living/tv_floating.png", "Image/Sofa/4.jpg", "Image/Tipai/n.jpg", "Image/Template 1.jpg", "Image/Tijori/new_wardrobe.png"};
        string[] tvNames = {"Modern Entertainment", "Floating Console", "Living Room Set", "Corner TV Stand", "Premium Wall Unit", "Media Cabinet"};
        for(int i=0; i<tvImgs.Length; i++) 
            list.Add(new ProductDetail{ Name=tvNames[i], Image=tvImgs[i], Price=15000 + i*1500, Category="tv" });

        return list;
    }
}