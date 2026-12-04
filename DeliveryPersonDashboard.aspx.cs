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
    public partial class DeliveryPersonDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["dpid"] == null)
            {
                Response.Redirect("Login.aspx"); // not logged in, go back to home
            }
            if (!IsPostBack)
            {
                BindOrders();
            }
        }

        private void BindOrders()
        {
            string id = Session["dpid"].ToString();
            string query = @"
        SELECT o.orderid, o.address AS OrderAddress, o.phone AS Phone,
               u.uname AS CustomerName,
               r.res_name AS RestaurantName, r.res_address AS RestaurantAddress
        FROM Orders o
        INNER JOIN Users u ON o.uid = u.uid
        INNER JOIN Restaurant r ON o.res_id = r.res_id
        WHERE o.status = 'DriverAssigning' and o.dpid=@id"; // Example filter

            using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", id);
                SqlDataReader dr = cmd.ExecuteReader();
                rptOrders.DataSource = dr;
                rptOrders.DataBind();
            }
        }

        protected void rptOrders_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string orderId = e.CommandArgument.ToString();
            string driverId = Session["dpid"].ToString();

            if (e.CommandName == "Confirm")
            {
                UpdateOrderStatus(orderId, "OutOfDelivery", driverId, true); // true = change dpavail
            }
            else if (e.CommandName == "Cancel")
            {
                UpdateOrderStatus(orderId, "DriverCancel", null, false); // false = don't change dpavail
            }

            BindOrders(); // refresh list
        }

        private void UpdateOrderStatus(string orderId, string status, string dpid, bool updateDriverAvail)
        {
            using (SqlConnection con = new SqlConnection(
                @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();
                SqlTransaction tran = con.BeginTransaction();

                try
                {
                    // Update Orders table
                    string query = "UPDATE Orders SET status=@status, dpid=@dpid WHERE orderid=@orderid";
                    using (SqlCommand cmd = new SqlCommand(query, con, tran))
                    {
                        cmd.Parameters.AddWithValue("@status", status);
                        if (dpid == null)
                            cmd.Parameters.AddWithValue("@dpid", DBNull.Value);
                        else
                            cmd.Parameters.AddWithValue("@dpid", dpid);
                        cmd.Parameters.AddWithValue("@orderid", orderId);

                        cmd.ExecuteNonQuery();
                    }

                    // If confirmed, set driver unavailable
                    if (updateDriverAvail && dpid != null)
                    {
                        string updateDriver = "UPDATE DeliPerson SET dpavail=0 WHERE dpid=@dpid";
                        using (SqlCommand cmd2 = new SqlCommand(updateDriver, con, tran))
                        {
                            cmd2.Parameters.AddWithValue("@dpid", dpid);
                            cmd2.ExecuteNonQuery();
                        }
                    }

                    tran.Commit();
                }
                catch
                {
                    tran.Rollback();
                    throw;
                }
            }
        }


        protected void btnresaccount_Click(object sender, EventArgs e)
        {
            Response.Redirect("DeliveryAccount.aspx");
        }
    }
}