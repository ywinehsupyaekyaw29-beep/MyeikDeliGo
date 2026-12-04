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
    public partial class RestaurantDashboard : System.Web.UI.Page
    {
        public int menuCount = 0;
        public int porderCount = 0;
        public int dpCount = 0;
        public int horderCount = 0;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["resid"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            if (!IsPostBack)
            {
                TotalCount();
            }
        }


        private void TotalCount()
        {
            string connStr = @"Data Source=(LocalDB)\v11.0;AttachDbFilename=C:\Myeik Deligo Implementation\Deligo\App_Data\Deligo.mdf;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string resid = Session["resid"].ToString();
                con.Open();
                string menuqry = "select count(*) from menuitems where res_id=@res_id";
                SqlCommand cmd = new SqlCommand(menuqry, con);
                cmd.Parameters.AddWithValue("@res_id", resid);
                menuCount = (int)cmd.ExecuteScalar();
                lblmenu.Text = menuCount.ToString();

                string porderqry = "select count(*) from orders where res_id=@res_id and status='pending'";
                cmd = new SqlCommand(porderqry, con);
                cmd.Parameters.AddWithValue("@res_id", resid);
                porderCount = (int)cmd.ExecuteScalar();
                lblporder.Text= porderCount.ToString();

                string dpqry = "select count(*) from deliperson where dpavail='True'";
                cmd = new SqlCommand(dpqry, con);
                dpCount = (int)cmd.ExecuteScalar();
                lbldp.Text = dpCount.ToString();

                string horderqry = "select count(*) from orders where res_id=@res_id and status='delivery completed'";
                cmd = new SqlCommand(horderqry, con);
                cmd.Parameters.AddWithValue("@res_id", resid);
                horderCount = (int)cmd.ExecuteScalar();
                lblhorder.Text = horderCount.ToString();
                con.Close();
            }
        }

        protected void btnresaccount_Click(object sender, EventArgs e)
        {
            Response.Redirect("ResAccount.aspx");
        }
    }
}