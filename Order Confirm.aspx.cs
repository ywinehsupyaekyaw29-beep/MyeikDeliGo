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
    public partial class Order_Confirm : System.Web.UI.Page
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
        WHERE o.status = 'OutofDelivery' and o.dpid=@id"; // Example filter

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
            string dpid = Session["dpid"].ToString();
            if (e.CommandName == "Done")
            {
                UpdateOrderStatus(orderId, "Delivered", dpid);
            }

            BindOrders(); // refresh list
        }

        private void UpdateOrderStatus(string orderId, string status, string dpid)
        {
            string queryOrder = "UPDATE Orders SET status = @status, dpid = @dpid WHERE orderid = @orderid";
            string queryDriver = "UPDATE DeliPerson SET dpavail = 1, dptotalfee = ISNULL(dptotalfee,0) + @fee WHERE dpid = @dpid";

            using (SqlConnection con = new SqlConnection(
                 @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                con.Open();
                SqlTransaction tran = con.BeginTransaction();

                try
                {
                    // Update Orders
                    using (SqlCommand cmdOrder = new SqlCommand(queryOrder, con, tran))
                    {
                        cmdOrder.Parameters.AddWithValue("@status", status);

                        if (string.IsNullOrEmpty(dpid))
                            cmdOrder.Parameters.AddWithValue("@dpid", DBNull.Value);
                        else
                            cmdOrder.Parameters.AddWithValue("@dpid", dpid);

                        cmdOrder.Parameters.AddWithValue("@orderid", orderId);
                        cmdOrder.ExecuteNonQuery();
                    }

                    // If driver exists, update availability & total fee
                    if (!string.IsNullOrEmpty(dpid))
                    {
                        using (SqlCommand cmdDriver = new SqlCommand(queryDriver, con, tran))
                        {
                            cmdDriver.Parameters.AddWithValue("@dpid", dpid);
                            cmdDriver.Parameters.AddWithValue("@fee", 2000);
                            cmdDriver.ExecuteNonQuery();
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