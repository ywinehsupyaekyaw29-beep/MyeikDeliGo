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
    public partial class AdminViewOrder : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["uid"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            if (!IsPostBack)
            {
                BindOrders();
            }
        }

        private void BindOrders()
        {
            using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                string qry = @"SELECT o.OrderID, c.uname AS CustomerName, o.ordertime, 
                              (SELECT COUNT(*) FROM OrderItems oi WHERE oi.OrderID = o.OrderID) AS ItemCount,
                              o.TotalAmount, o.Status, r.res_name
                       FROM Orders o
                       INNER JOIN Users c ON o.uid = c.uid
                       INNER JOIN Restaurant r ON o.res_id = r.res_id order by o.ordertime desc";

                SqlDataAdapter da = new SqlDataAdapter(qry, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvOrders.DataSource = dt;
                gvOrders.DataBind();
            }
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewDetails")
            {
                string orderId = e.CommandArgument.ToString();
                LoadOrderDetails(orderId);
                pnlOrderDetails.Visible = true;
            }
        }

        private void LoadOrderDetails(string orderId)
        {
            using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True"))
            {
                // Get order + customer info
                string qry = @"SELECT o.OrderID, o.ordertime, o.Status, o.Subtotal, o.DeliFee, o.TotalAmount,
                              c.uname, c.uemail, o.Address, o.phone
                       FROM Orders o
                       INNER JOIN users c ON o.uid = c.uid
                       WHERE o.OrderID = @OrderID";

                SqlCommand cmd = new SqlCommand(qry, con);
                cmd.Parameters.AddWithValue("@OrderID", orderId);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    lblModalOrderId.Text = dr["OrderID"].ToString();
                    lblOrderDate.Text = Convert.ToDateTime(dr["ordertime"]).ToString("dd MMM yyyy, hh:mm tt");
                    lblOrderStatus.Text = dr["Status"].ToString();
                    lblCustomerName.Text = dr["uname"].ToString();
                    lblCustomerPhone.Text = dr["Phone"].ToString();
                    lblCustomerEmail.Text = dr["uemail"].ToString();
                    lblCustomerAddress.Text = dr["Address"].ToString();
                    lblSubtotal.Text = string.Format("{0:N0} MMK", dr["Subtotal"]);
                    lblDeliveryFee.Text = string.Format("{0:N0} MMK", dr["DeliFee"]);
                    lblOrderTotal.Text = string.Format("{0:N0} MMK", dr["TotalAmount"]);
                }
                dr.Close();

                // Get order items
                string qryItems = @"SELECT m.ItemName, oi.Quantity, m.itemprice, (oi.Quantity * m.itemprice) AS Total
                            FROM OrderItems oi
                            INNER JOIN MenuItems m ON oi.ItemID = m.ItemID
                            WHERE oi.OrderID = @OrderID";

                SqlDataAdapter da = new SqlDataAdapter(qryItems, con);
                da.SelectCommand.Parameters.AddWithValue("@OrderID", orderId);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvOrderItems.DataSource = dt;
                gvOrderItems.DataBind();
            }
        }

        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlOrderDetails.Visible = false;
        }


        protected void btnadmindashboard_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminDashboard.aspx");
        }

        protected void btnadminvieworder_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminViewOrder.aspx");
        }

        protected void btnadminuser_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminUser.aspx");
        }

        protected void btnlogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Index.aspx");
        }
    }
}