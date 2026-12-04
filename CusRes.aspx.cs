using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
namespace Deligo
{
    public partial class CusRes : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["resid"] == null)
            {
                Response.Redirect("CusViewRes.aspx"); // not logged in, go back to home
            }
            if (!IsPostBack)
            {
                string resId = Session["resid"].ToString();
                if (!string.IsNullOrEmpty(resId))
                {
                    // Example: use it in a query
                    using (SqlConnection con = new SqlConnection(
                        @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
                    {
                        con.Open();
                        string qry = "SELECT * FROM restaurant WHERE res_id=@resId";
                        SqlCommand cmd = new SqlCommand(qry, con);
                        cmd.Parameters.AddWithValue("@resId", resId);

                        SqlDataReader dr = cmd.ExecuteReader();
                        if (dr.Read())
                        {
                            lblresname.Text = dr["res_name"].ToString();
                            lbladdress.Text = dr["res_address"].ToString();
                        }
                    }
                    LoadMenu(resId);
                }
            }
        }
                
            

            private void LoadMenu(string resId)
    {
        using (SqlConnection con = new SqlConnection(
            @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
        {
            con.Open();
            string qry = "SELECT * FROM MenuItems WHERE res_id=@resId";
            SqlCommand cmd = new SqlCommand(qry, con);
            cmd.Parameters.AddWithValue("@resId", resId);

            SqlDataReader dr = cmd.ExecuteReader();
            rptMenu.DataSource = dr;
            rptMenu.DataBind();
        }
    }
        }
    }
