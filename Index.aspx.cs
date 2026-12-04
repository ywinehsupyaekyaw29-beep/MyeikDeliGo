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
    public partial class Index : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindMenuItems();
                BlindRestaurant();
            }
        }

        private void BlindRestaurant()
        {
            string query = "SELECT TOP 3 * FROM Restaurant ORDER BY NEWID()";

            using (SqlConnection conn = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptRestaurants.DataSource = dt;
                rptRestaurants.DataBind();
            }
        }

        private void BindMenuItems()
        {
            using (SqlConnection conn = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                string query = @"
                SELECT TOP 3 m.ItemName, m.ItemDesc, m.Itemprice, m.Itemimg, r.res_name
                FROM MenuItems m
                INNER JOIN Restaurant r ON m.res_id = r.res_id
                WHERE m.Isavail = 1
                ORDER BY NEWID();";   // Random 3

                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptMenuItems.DataSource = dt;
                rptMenuItems.DataBind();
            }
        }
    }
}