using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class Order : System.Web.UI.Page
{
    // Use the connection string exactly as you provided
    string connString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\admin\OneDrive\Pictures\Documents\nns_order.mdf;Integrated Security=True;Connect Timeout=30;User Instance=True ";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Read Data from URL (Product info)
            if (Request.QueryString["name"] != null) lblProductName.InnerText = Request.QueryString["name"];
            if (Request.QueryString["price"] != null) lblPrice.InnerText = "₹" + Request.QueryString["price"];
            if (Request.QueryString["img"] != null) imgProduct.ImageUrl = Request.QueryString["img"];
        }
    }

    protected void btnConfirm_Click(object sender, EventArgs e)
    {
        try
        {
            using (SqlConnection cn = new SqlConnection(connString))
            {
                // SQL Command using Parameters (@) to avoid syntax errors and hacks
                string sql = "INSERT INTO Orders (Name, Email, Address, Quantity, Payment) VALUES (@name, @email, @addr, @qty, @pay)";

                using (SqlCommand cmd = new SqlCommand(sql, cn))
                {
                    // Adding values to parameters
                    cmd.Parameters.AddWithValue("@name", txtName.Text);
                    cmd.Parameters.AddWithValue("@email", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@addr", txtAddress.Text);
                    cmd.Parameters.AddWithValue("@qty", txtQuantity.Text);
                    cmd.Parameters.AddWithValue("@pay", rblPayment.SelectedValue);

                    cn.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    cn.Close();

                    if (rowsAffected > 0)
                    {
                        Response.Write("<script>alert('Order Placed Successfully!'); window.location='Home.aspx';</script>");
                    }
                    else
                    {
                        Response.Write("<script>alert('Error: Could not save data.')</script>");
                    }
                }
            }
        }
        catch (Exception ex)
        {
            // This will show you exactly what is wrong if it fails
            Response.Write("<script>alert('Database Error: " + ex.Message.Replace("'", "") + "');</script>");
        }
    }
}