using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO; // Required for Path and Directory

public partial class Admin : System.Web.UI.Page
{
    // Connection string for Orders and Offers
    string orderConn = @"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\admin\OneDrive\Pictures\Documents\nns_order.mdf;Integrated Security=True;Connect Timeout=30;User Instance=True";

    // Connection string for Contacts
    string contactConn = @"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\admin\OneDrive\Pictures\Documents\nns_contact.mdf;Integrated Security=True;Connect Timeout=30;User Instance=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["AdminAuth"] != null && Session["AdminAuth"].ToString() == "true")
        {
            pnlLogin.Visible = false;
            pnlDashboard.Visible = true;

            if (!IsPostBack)
            {
                mvAdmin.ActiveViewIndex = 0;
                BindOrderData();
            }
        }
        else
        {
            pnlLogin.Visible = true;
            pnlDashboard.Visible = false;
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        if (txtAdminId.Text == "nns" && txtAdminPass.Text == "123")
        {
            Session["AdminAuth"] = "true";
            pnlLogin.Visible = false;
            pnlDashboard.Visible = true;
            mvAdmin.ActiveViewIndex = 0;
            BindOrderData();
        }
        else
        {
            lblLoginMsg.Text = "Invalid Credentials";
        }
    }

    protected void SwitchView(object sender, EventArgs e)
    {
        Button btn = (Button)sender;
        int viewIndex = int.Parse(btn.CommandArgument);
        mvAdmin.ActiveViewIndex = viewIndex;

        btnOrder.CssClass = "menu-item";
        btnContact.CssClass = "menu-item";
        btnOffer.CssClass = "menu-item";
        btn.CssClass = "menu-item active";

        if (viewIndex == 0)
        {
            BindOrderData();
        }
        else if (viewIndex == 1)
        {
            BindContactData();
        }
    }

    private void BindOrderData()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(orderConn))
            {
                string query = "SELECT * FROM Orders";
                SqlDataAdapter sda = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                gvOrders.DataSource = dt;
                gvOrders.DataBind();
            }
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Order Error: " + ex.Message.Replace("'", "") + "');</script>");
        }
    }

    private void BindContactData()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(contactConn))
            {
                string query = "SELECT Name, title, message FROM Contact";
                SqlDataAdapter sda = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                gvContact.DataSource = dt;
                gvContact.DataBind();
            }
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Contact Error: " + ex.Message.Replace("'", "") + "');</script>");
        }
    }

    protected void btnUploadOffer_Click(object sender, EventArgs e)
    {
        if (fuOffer.HasFile)
        {
            try
            {
                string fileName = Path.GetFileName(fuOffer.FileName);
                string folderPath = Server.MapPath("~/Uploads/");
                if (!Directory.Exists(folderPath)) { Directory.CreateDirectory(folderPath); }

                string savePath = Path.Combine(folderPath, fileName);
                fuOffer.SaveAs(savePath);

                using (SqlConnection con = new SqlConnection(orderConn))
                {
                    // Explicitly setting IsActive to 1 here
                    string query = "INSERT INTO Offers (ProductName, Description, ImagePath, OriginalPrice, OfferPrice, IsActive) " +
                                   "VALUES (@name, @desc, @path, @old, @new, 1)";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@name", txtOfferTitle.Text);
                        cmd.Parameters.AddWithValue("@desc", txtDesc.Text);
                        cmd.Parameters.AddWithValue("@path", "Uploads/" + fileName);
                        cmd.Parameters.AddWithValue("@old", Convert.ToDecimal(txtOldPrice.Text));
                        cmd.Parameters.AddWithValue("@new", Convert.ToDecimal(txtNewPrice.Text));

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
                lblMsg.Text = "Offer Uploaded Successfully!";
            }
            catch (Exception ex) { lblMsg.Text = "Error: " + ex.Message; }
        }
    }
}