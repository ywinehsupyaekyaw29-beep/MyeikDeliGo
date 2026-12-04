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
    public partial class CusViewRes : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["uid"] == null)
            {
                Response.Redirect("Login.aspx"); // not logged in, go back to home
            }
            if (!IsPostBack)
            {
                LoadRestaurants(); // Load all restaurants initially
            }
            
        }

        // Method to load restaurants, optionally filtered by keyword
        private void LoadRestaurants(string keyword = "")
        {
            using (SqlConnection conn = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                string query = "SELECT * FROM Restaurant where res_oc = 1";

                if (!string.IsNullOrEmpty(keyword))
                {
                    query += " And res_name LIKE @keyword";
                }

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (!string.IsNullOrEmpty(keyword))
                    {
                        cmd.Parameters.AddWithValue("@keyword", "%" + keyword + "%");
                    }

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptRestaurants.DataSource = dt;
                    rptRestaurants.DataBind();
                }
            }
        }

        protected void rptRestaurants_ItemCommand(object source, RepeaterCommandEventArgs e)
        {

        }

        protected void ViewMenu_Command(object sender, CommandEventArgs e)
        {
            Session["resid"] = e.CommandArgument;
            Response.Redirect("CusRes.aspx");
        }


        protected void btnsearch_Click(object sender, EventArgs e)
        {
            string keyword = txtsearch.Text.Trim();
            LoadRestaurants(keyword); // Filter restaurants by keyword
        }
    }
}