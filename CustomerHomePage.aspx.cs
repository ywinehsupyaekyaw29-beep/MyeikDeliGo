using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Deligo
{
    public partial class CustomerHomePage : System.Web.UI.Page
    {
        private readonly string connectionString =
            @"Data Source=(LocalDB)\v11.0;
              AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;
              Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check customer login
            if (Session["uid"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindRestaurants();
                BindMenuItems();
            }
        }


        // =========================================================
        // LOAD 3 RANDOM RESTAURANTS
        // =========================================================

        private void BindRestaurants()
        {
            string query = @"
                SELECT TOP 3
                    res_id,
                    res_name,
                    res_address,
                    res_oc,
                    res_image
                FROM Restaurant
                ORDER BY NEWID()";

            using (SqlConnection conn =
                new SqlConnection(connectionString))
            {
                using (SqlDataAdapter da =
                    new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();

                    da.Fill(dt);

                    rptRestaurants.DataSource = dt;
                    rptRestaurants.DataBind();
                }
            }
        }


        // =========================================================
        // LOAD 3 RANDOM AVAILABLE FOOD ITEMS
        // =========================================================

        private void BindMenuItems()
        {
            string query = @"
                SELECT TOP 3
                    m.ItemName,
                    m.ItemDesc,
                    m.Itemprice,
                    m.Itemimg,
                    m.res_id,
                    r.res_name
                FROM MenuItems m
                INNER JOIN Restaurant r
                    ON m.res_id = r.res_id
                WHERE m.Isavail = 1
                ORDER BY NEWID()";

            using (SqlConnection conn =
                new SqlConnection(connectionString))
            {
                using (SqlDataAdapter da =
                    new SqlDataAdapter(query, conn))
                {
                    DataTable dt = new DataTable();

                    da.Fill(dt);

                    rptMenuItems.DataSource = dt;
                    rptMenuItems.DataBind();
                }
            }
        }


        // =========================================================
        // RESTAURANT CARD CLICK
        // =========================================================

        protected void RestaurantCard_Command(
            object sender,
            CommandEventArgs e)
        {
            if (e.CommandArgument != null)
            {
                string resId = e.CommandArgument.ToString();

                Session["resid"] = resId;

                Response.Redirect("CusRes.aspx");
            }
        }


        // =========================================================
        // FOOD CARD CLICK
        // =========================================================

        protected void MenuCard_Command(
            object sender,
            CommandEventArgs e)
        {
            if (e.CommandArgument != null)
            {
                string resId = e.CommandArgument.ToString();

                Session["resid"] = resId;

                Response.Redirect("CusRes.aspx");
            }
        }
    }
}