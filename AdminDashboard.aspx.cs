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
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["uid"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            if (!IsPostBack)
            {
                TotalOrder();
                TotalCus();
                PendingOrder();
                BindOrders();
            }
        }

        private void TotalOrder()
        {
            string connStr = @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                string qry = "select count(*) from orders";
                SqlCommand cmd = new SqlCommand(qry, con);
                int orderCount = (int)cmd.ExecuteScalar();
                lbltotalorder.Text = orderCount.ToString();
                con.Close();
            }
        }

        private void TotalCus()
        {
            string connStr = @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                string qry = "select count(*) from users where ustatus='customer'";
                SqlCommand cmd = new SqlCommand(qry, con);
                int cus = (int)cmd.ExecuteScalar();
                lblcus.Text = cus.ToString();
                con.Close();
            }
        }

        private void PendingOrder()
        {
            string connStr = @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                string qry = "select count(*) from orders where status='pending'";
                SqlCommand cmd = new SqlCommand(qry, con);
                int porder = (int)cmd.ExecuteScalar();
                lblporder.Text = porder.ToString();
                con.Close();
            }
        }

        private void BindOrders()
        {
            string connStr = @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                string query = @"
            SELECT o.orderid, 
                   u.uname AS customername, 
                   r.res_name AS restaurantname, 
                   o.ordertime, 
                   o.totalamount, 
                   o.status
            FROM Orders o
            JOIN Users u ON o.uid = u.uid
            JOIN Restaurant r ON o.res_id = r.res_id
            ORDER BY o.ordertime DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvOrders.DataSource = dt;
                gvOrders.DataBind();
                con.Close();
            }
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