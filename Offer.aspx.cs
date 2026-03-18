using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Offer : System.Web.UI.Page
{
    string connString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\admin\OneDrive\Pictures\Documents\nns_order.mdf;Integrated Security=True;Connect Timeout=30;User Instance=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadOffers();
        }
    }

    private void LoadOffers()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                // Removed 'IsActive = 1' filter temporarily to see if data appears
                // Added COALESCE to handle potential NULL values in prices
                string query = @"SELECT ProductName, ImagePath, 
                                COALESCE(OriginalPrice, 0) as OriginalPrice, 
                                COALESCE(OfferPrice, 0) as OfferPrice, 
                                Description, 
                                CAST(((COALESCE(OriginalPrice, 0) - COALESCE(OfferPrice, 0)) / NULLIF(OriginalPrice, 0)) * 100 AS INT) AS DiscountPercent 
                                FROM Offers";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    sda.Fill(dt);

                    // Debug: Check if data actually exists
                    if (dt.Rows.Count > 0)
                    {
                        rptOffers.DataSource = dt;
                        rptOffers.DataBind();
                    }
                    else
                    {
                        // This will tell you if the table is simply empty
                        Response.Write("<h3 style='color:yellow; text-align:center; margin-top:50px;'>No offers found in database.</h3>");
                    }
                }
            }
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
        }
    }
}