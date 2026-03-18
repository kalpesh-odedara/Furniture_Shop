using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class Contact : System.Web.UI.Page
{
    int i;
    SqlConnection cn;
    SqlCommand cmd;
    SqlDataReader dr;
     

    protected void Page_Load(object sender, EventArgs e)
    {
        // Use the connection string from Web.config for consistency
        cn = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\admin\OneDrive\Pictures\Documents\nns_contact.mdf;Integrated Security=True;Connect Timeout=30;User Instance=True ");

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string name = txtName.Text;
        string title = txtTitle.Text;
        string message = txtMessage.Text;
       

        cmd = new SqlCommand("insert into Contact values('" + name + "','" + title + "', '" + message + "')", cn);

        cn.Open();
        i = cmd.ExecuteNonQuery();
        cn.Close();

        if (i > 0)
        {
            Response.Write("Message sent Successfully!");
        }
        else
        {
            Response.Write("Try Again ,please!");
        }
    }
}