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
    public partial class ResDriver : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(Session["orderId"] == null){
                Response.Redirect("ResOrder.aspx");
            }
            if (!IsPostBack)
            {
                LoadDeliveries();
            }
        }

        protected void btnresaccount_Click(object sender, EventArgs e)
        {
            Response.Redirect("ResAccount.aspx");
        }

        private void LoadDeliveries()
        {
            using (SqlConnection conn = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                string query = @"
                    SELECT dpid AS ID, dpname AS Name, dpphone AS Phone, dpemail AS Email
                    FROM DeliPerson
                    WHERE dpavail = 1"; // show only available drivers

                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvDeliveries.DataSource = dt;
                gvDeliveries.DataBind();
            }
        }

        protected void gvDeliveries_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "SelectRow")
            {
                string driverId = e.CommandArgument.ToString();

                // Example: assign this driver to an order
                // (Here you can pass orderId from query string/session)
                string orderId = Session["orderId"].ToString(); // example, replace with real

                using (SqlConnection conn = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
                {
                    conn.Open();

                    string query = "UPDATE Orders SET dpid=@dpid, status='DriverAssigning' WHERE orderid=@orderid";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@dpid", driverId);
                    cmd.Parameters.AddWithValue("@orderid", orderId);

                    int rows = cmd.ExecuteNonQuery();

                    Response.Write("<script>alert('Selected Success! Please Wait a moment to confirm Deliver!')</script>");
                    Response.Redirect("ResOrder.aspx");
                }
            }
        }
    }
}